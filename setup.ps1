#requires -Version 5.1

param(
    [Parameter(Position = 0)]
    [Alias('DownloadsUrl')]
    [string]$DownloadsSource = 'https://changyaochen.github.io/MECE4614/downloads'
)

$ErrorActionPreference = 'Stop'

Set-Variable -Name COURSE_FOLDER_NAME -Value 'industrial-machine-vision' -Option ReadOnly
Set-Variable -Name UV_VERSION -Value '0.14.0' -Option ReadOnly
Set-Variable -Name PYTHON_VERSION -Value '3.13' -Option ReadOnly

function Write-SetupStep {
    param([int]$Number, [int]$IconCode, [string]$Message)

    # Unicode code points keep the script readable by Windows PowerShell 5.1.
    $icon = [char]::ConvertFromUtf32($IconCode)
    Write-Host "$icon [$Number/4] $Message"
}

function Get-InstalledUvVersion {
    param([string]$UvPath)

    if (Test-Path -LiteralPath $UvPath -PathType Leaf) {
        try {
            $versionOutput = & $UvPath --version 2>$null
            if ($LASTEXITCODE -eq 0 -and ($versionOutput -join ' ') -match '^uv (\S+)') {
                return $Matches[1]
            }
        } catch {
            Write-Verbose 'The existing uv installation could not run.'
        }
    }
    return $null
}

function Install-CourseUv {
    param([string]$ToolsFolder)

    $uv = Join-Path $ToolsFolder 'uv.exe'
    if ((Get-InstalledUvVersion $uv) -eq $UV_VERSION) {
        Write-Host "  uv $UV_VERSION is already installed."
        return
    }

    $env:UV_INSTALL_DIR = $null
    $env:UV_UNMANAGED_INSTALL = $ToolsFolder
    $installer = Invoke-RestMethod -UseBasicParsing -Uri "https://astral.sh/uv/$UV_VERSION/install.ps1"
    & ([scriptblock]::Create($installer))

    if ((Get-InstalledUvVersion $uv) -ne $UV_VERSION) {
        throw "The uv installer did not install the expected version ($UV_VERSION)."
    }
}

function Update-CourseFiles {
    param([string]$DownloadsSource, [string]$CourseFolder, [string]$StageFolder)

    # Download everything to a temporary directory before updating the project.
    $files = @('pyproject.toml', 'uv.lock', 'check-setup.py', 'course-check-camera.py', 'update.sh', 'update.ps1')

    foreach ($file in $files) {
        Write-Host "  $file"
        $download = Join-Path $StageFolder $file
        if ($DownloadsSource.StartsWith('https://', [StringComparison]::OrdinalIgnoreCase)) {
            Invoke-WebRequest -UseBasicParsing -Uri "$DownloadsSource/$file" -OutFile $download
        } else {
            [IO.File]::Copy((Join-Path $DownloadsSource $file), $download)
        }
        if ((Get-Item -LiteralPath $download).Length -eq 0) {
            throw "The download of $file was empty."
        }
    }

    foreach ($file in $files) {
        $download = Join-Path $StageFolder $file
        $destination = Join-Path $CourseFolder $file

        if (Test-Path -LiteralPath $destination) {
            # Replace an existing course file atomically on the same disk.
            $backup = Join-Path $StageFolder ($file + '.bak')
            [IO.File]::Replace($download, $destination, $backup)
        } else {
            [IO.File]::Move($download, $destination)
        }
    }
}

# A direct invocation from the course checkout uses its local assets.
if (-not $PSBoundParameters.ContainsKey('DownloadsSource') -and $PSScriptRoot) {
    $localDownloads = Join-Path $PSScriptRoot 'downloads'
    if (Test-Path -LiteralPath (Join-Path $localDownloads 'uv.lock') -PathType Leaf) {
        $DownloadsSource = $localDownloads
    }
}

$baseUri = $null
if ([Uri]::TryCreate($DownloadsSource, [UriKind]::Absolute, [ref]$baseUri) -and
    $baseUri.Scheme -eq 'https') {
    $DownloadsSource = $DownloadsSource.TrimEnd('/')
} elseif (Test-Path -LiteralPath $DownloadsSource -PathType Container) {
    $DownloadsSource = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($DownloadsSource)
} else {
    throw 'Use an HTTPS downloads URL or an existing local downloads directory.'
}

$courseFolder = Join-Path $env:USERPROFILE $COURSE_FOLDER_NAME
if ($env:IMV_HOME) {
    $courseFolder = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($env:IMV_HOME)
} elseif ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
    $selectedFolder = Read-Host "Project directory [$courseFolder]"
    if ($selectedFolder) {
        $courseFolder = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($selectedFolder)
    }
}

$toolsFolder = Join-Path $courseFolder '.tools'
$uv = Join-Path $toolsFolder 'uv.exe'
$python = Join-Path $courseFolder '.venv\Scripts\python.exe'
$stageFolder = Join-Path $courseFolder ('.setup-' + [Guid]::NewGuid().ToString('N'))

$previousTls = [Net.ServicePointManager]::SecurityProtocol
$previousUvInstallDir = $env:UV_INSTALL_DIR
$previousUvUnmanagedInstall = $env:UV_UNMANAGED_INSTALL
$previousProjectEnvironment = $env:UV_PROJECT_ENVIRONMENT

try {
    # Windows PowerShell 5.1 may default to an older TLS protocol.
    [Net.ServicePointManager]::SecurityProtocol = $previousTls -bor [Net.SecurityProtocolType]::Tls12

    [void][IO.Directory]::CreateDirectory($toolsFolder)
    [void][IO.Directory]::CreateDirectory($stageFolder)

    Write-Host "Setting up Industrial Machine Vision in $courseFolder"
    Write-SetupStep 1 0x1F9F0 "Checking uv $UV_VERSION..."
    Install-CourseUv $toolsFolder

    Write-SetupStep 2 0x1F4E6 'Downloading course files...'
    Update-CourseFiles $DownloadsSource $courseFolder $stageFolder
    Remove-Item -LiteralPath $stageFolder -Recurse -Force

    Write-SetupStep 3 0x1F40D "Setting up Python $PYTHON_VERSION and the locked packages..."
    $env:UV_PROJECT_ENVIRONMENT = '.venv'
    Push-Location -LiteralPath $courseFolder
    try {
        # 64-bit x86 Python also runs under Windows 11 ARM64 emulation.
        & $uv sync --locked --managed-python --no-build --python "cpython-${PYTHON_VERSION}-windows-x86_64"
        if ($LASTEXITCODE -ne 0) {
            throw "uv could not set up the course environment (exit code $LASTEXITCODE)."
        }

        Write-SetupStep 4 0x1F50E 'Checking the Python environment...'
        & $python check-setup.py
        if ($LASTEXITCODE -ne 0) {
            throw "The installation check failed (exit code $LASTEXITCODE)."
        }
    } finally {
        Pop-Location
    }

    Write-Host "`n$([char]::ConvertFromUtf32(0x2705)) Setup complete. To capture an image from your laptop's webcam:"
    $quotedCourseFolder = "'" + $courseFolder.Replace("'", "''") + "'"
    Write-Host "  Set-Location -LiteralPath $quotedCourseFolder"
    Write-Host '  .\.venv\Scripts\python.exe course-check-camera.py 0 frame.png'
} catch {
    Write-Host "$([char]::ConvertFromUtf32(0x274C)) Setup did not complete. Check the error and run the setup command again."
    throw
} finally {
    [Net.ServicePointManager]::SecurityProtocol = $previousTls
    $env:UV_INSTALL_DIR = $previousUvInstallDir
    $env:UV_UNMANAGED_INSTALL = $previousUvUnmanagedInstall
    $env:UV_PROJECT_ENVIRONMENT = $previousProjectEnvironment
    if (Test-Path -LiteralPath $stageFolder) {
        Remove-Item -LiteralPath $stageFolder -Recurse -Force -ErrorAction SilentlyContinue
    }
}
