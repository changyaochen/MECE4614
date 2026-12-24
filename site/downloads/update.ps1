#requires -Version 5.1

$ErrorActionPreference = 'Stop'
$courseFolder = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).ProviderPath }
$siteUrl = if ($env:IMV_SITE_URL) { $env:IMV_SITE_URL.TrimEnd('/') } else { 'https://changyaochen.github.io/MECE4614' }
$uri = $null
if (-not [Uri]::TryCreate($siteUrl, [UriKind]::Absolute, [ref]$uri) -or $uri.Scheme -ne 'https') {
    throw 'The course website URL must use HTTPS.'
}

$previousHome = $env:IMV_HOME
$previousTls = [Net.ServicePointManager]::SecurityProtocol
try {
    [Net.ServicePointManager]::SecurityProtocol = $previousTls -bor [Net.SecurityProtocolType]::Tls12
    Write-Host "$([char]::ConvertFromUtf32(0x1F4E5)) Checking for course updates..."
    $installer = Invoke-RestMethod -UseBasicParsing -Uri "$siteUrl/setup.ps1"
    if (-not $installer) {
        throw 'The installer download was empty. Please try again.'
    }
    $env:IMV_HOME = $courseFolder
    & ([scriptblock]::Create($installer)) "$siteUrl/downloads"
    Write-Host "$([char]::ConvertFromUtf32(0x2705)) Course update complete."
} finally {
    $env:IMV_HOME = $previousHome
    [Net.ServicePointManager]::SecurityProtocol = $previousTls
}
