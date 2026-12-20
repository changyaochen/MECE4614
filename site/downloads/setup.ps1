#requires -Version 5.1

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$DownloadsUrl
)

$ErrorActionPreference = 'Stop'

$baseUri = $null
if (-not [Uri]::TryCreate($DownloadsUrl, [UriKind]::Absolute, [ref]$baseUri) -or
    $baseUri.Scheme -ne 'https') {
    throw 'Use the HTTPS downloads URL from the course website.'
}
$DownloadsUrl = $DownloadsUrl.TrimEnd('/')

$courseFolder = Join-Path $env:USERPROFILE 'industrial-machine-vision'
if ($env:IMV_HOME) {
    $courseFolder = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($env:IMV_HOME)
}

$toolsFolder = Join-Path $courseFolder '.tools'
$uv = Join-Path $toolsFolder 'uv.exe'
$environmentFolder = Join-Path $courseFolder '.venv'
$python = Join-Path $environmentFolder 'Scripts\python.exe'
$stageFolder = Join-Path $courseFolder ('.setup-' + [Guid]::NewGuid().ToString('N'))

$previousTls = [Net.ServicePointManager]::SecurityProtocol
$previousUvInstallDir = $env:UV_INSTALL_DIR
$previousUvUnmanagedInstall = $env:UV_UNMANAGED_INSTALL
$previousProjectEnvironment = $env:UV_PROJECT_ENVIRONMENT
$previousPythonInstallDir = $env:UV_PYTHON_INSTALL_DIR
$previousCacheDir = $env:UV_CACHE_DIR
$previousPythonInstallBin = $env:UV_PYTHON_INSTALL_BIN
$previousPythonRegistry = $env:UV_PYTHON_INSTALL_REGISTRY

try {
    # Windows PowerShell 5.1 may default to an older TLS protocol.
    [Net.ServicePointManager]::SecurityProtocol = $previousTls -bor [Net.SecurityProtocolType]::Tls12

    [void][IO.Directory]::CreateDirectory($toolsFolder)
    [void][IO.Directory]::CreateDirectory($stageFolder)

    Write-Host "Setting up Industrial Machine Vision in $courseFolder"

    if (-not (Test-Path -LiteralPath $uv -PathType Leaf)) {
        Write-Host 'Installing the course-local uv package manager...'
        $env:UV_INSTALL_DIR = $null
        $env:UV_UNMANAGED_INSTALL = $toolsFolder
        $installer = Invoke-RestMethod -UseBasicParsing -Uri 'https://astral.sh/uv/install.ps1'
        & ([scriptblock]::Create($installer))

        if (-not (Test-Path -LiteralPath $uv -PathType Leaf)) {
            throw "The uv installer did not create $uv."
        }
    }

    # Download everything to a temporary directory before updating the project.
    $files = @('pyproject.toml', 'uv.lock', 'check-setup.py')
    if (-not (Test-Path -LiteralPath (Join-Path $courseFolder 'capture-frame.py'))) {
        $files += 'capture-frame.py'
    }

    Write-Host 'Downloading the course environment and example programs...'
    foreach ($file in $files) {
        $download = Join-Path $stageFolder $file
        Invoke-WebRequest -UseBasicParsing -Uri "$DownloadsUrl/$file" -OutFile $download
        if ((Get-Item -LiteralPath $download).Length -eq 0) {
            throw "The download of $file was empty."
        }
    }

    foreach ($file in $files) {
        $download = Join-Path $stageFolder $file
        $destination = Join-Path $courseFolder $file

        if (Test-Path -LiteralPath $destination) {
            if ($file -eq 'capture-frame.py') {
                continue
            }
            # Replace an existing configuration file atomically on the same disk.
            $backup = Join-Path $stageFolder ($file + '.bak')
            [IO.File]::Replace($download, $destination, $backup)
        } else {
            [IO.File]::Move($download, $destination)
        }
    }

    Write-Host 'Installing Python and the locked course packages...'
    $env:UV_PROJECT_ENVIRONMENT = $environmentFolder
    $env:UV_PYTHON_INSTALL_DIR = Join-Path $toolsFolder 'python'
    $env:UV_CACHE_DIR = Join-Path $toolsFolder 'cache'
    $env:UV_PYTHON_INSTALL_BIN = '0'
    $env:UV_PYTHON_INSTALL_REGISTRY = '0'
    Push-Location -LiteralPath $courseFolder
    try {
        # 64-bit x86 Python also runs under Windows 11 ARM64 emulation.
        & $uv sync --locked --managed-python --no-build --python cpython-3.11-windows-x86_64
        if ($LASTEXITCODE -ne 0) {
            throw "uv could not set up the course environment (exit code $LASTEXITCODE)."
        }

        Write-Host 'Checking the Python installation and image-processing libraries...'
        & $python check-setup.py
        if ($LASTEXITCODE -ne 0) {
            throw "The installation check failed (exit code $LASTEXITCODE)."
        }
    } finally {
        Pop-Location
    }

    Write-Host "`nSetup complete. To capture an image from your laptop's webcam:"
    $quotedCourseFolder = "'" + $courseFolder.Replace("'", "''") + "'"
    Write-Host "  Set-Location -LiteralPath $quotedCourseFolder"
    Write-Host '  .\.venv\Scripts\python.exe capture-frame.py 0 frame.png'
} catch {
    Write-Host 'Setup did not complete. Check the error below and your internet connection, then run the setup command again.'
    throw
} finally {
    [Net.ServicePointManager]::SecurityProtocol = $previousTls
    $env:UV_INSTALL_DIR = $previousUvInstallDir
    $env:UV_UNMANAGED_INSTALL = $previousUvUnmanagedInstall
    $env:UV_PROJECT_ENVIRONMENT = $previousProjectEnvironment
    $env:UV_PYTHON_INSTALL_DIR = $previousPythonInstallDir
    $env:UV_CACHE_DIR = $previousCacheDir
    $env:UV_PYTHON_INSTALL_BIN = $previousPythonInstallBin
    $env:UV_PYTHON_INSTALL_REGISTRY = $previousPythonRegistry
    if (Test-Path -LiteralPath $stageFolder) {
        Remove-Item -LiteralPath $stageFolder -Recurse -Force -ErrorAction SilentlyContinue
    }
}
