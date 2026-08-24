$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Atlas Theme Installer"
Write-Host "====================="
Write-Host ""

# Run from script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

# Detect editor
$Editor = $null
$EditorName = $null

if (Get-Command code-oss -ErrorAction SilentlyContinue) {
    $Editor = "code-oss"
    $EditorName = "Code - OSS"
}
elseif (Get-Command codium -ErrorAction SilentlyContinue) {
    $Editor = "codium"
    $EditorName = "VSCodium"
}
elseif (Get-Command code -ErrorAction SilentlyContinue) {
    $Editor = "code"
    $EditorName = "Visual Studio Code"
}
else {
    Write-Host "Error: No supported editor was found."
    Write-Host ""
    Write-Host "Supported editors:"
    Write-Host "  - Code - OSS"
    Write-Host "  - VSCodium"
    Write-Host "  - Visual Studio Code"
    exit 1
}

Write-Host "Detected editor: $EditorName"
Write-Host ""

# Check Node.js
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Node.js is required."
    exit 1
}

# Check npm
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "Error: npm is required."
    exit 1
}

Write-Host "Node: $(node --version)"
Write-Host "npm:  $(npm --version)"
Write-Host ""

# Install dependencies
if (Test-Path "package-lock.json") {
    Write-Host "Installing dependencies with npm ci..."
    npm ci
}
else {
    Write-Host "Installing dependencies with npm install..."
    npm install
}

Write-Host ""
Write-Host "Building Atlas..."
npx @vscode/vsce package

# Find newest VSIX
$Vsix = Get-ChildItem -Path $ScriptDir -Filter "atlas-theme-*.vsix" |
    Sort-Object LastWriteTime |
    Select-Object -Last 1

if (-not $Vsix) {
    Write-Host ""
    Write-Host "Error: Could not find the generated Atlas VSIX."
    exit 1
}

Write-Host ""
Write-Host "Package created:"
Write-Host "  $($Vsix.Name)"
Write-Host ""

Write-Host "Installing Atlas into $EditorName..."
& $Editor --install-extension $Vsix.FullName --force

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Error: Atlas installation failed."
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "Atlas was installed successfully."
Write-Host ""
Write-Host "To enable it:"
Write-Host "  Color Theme     -> Atlas Dark or Atlas Dune"
Write-Host "  File Icon Theme -> Atlas Icons"
Write-Host ""