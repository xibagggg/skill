param(
    [switch]$SkipOfficialSkills
)
$ErrorActionPreference = 'Stop'

Write-Host 'Checking Node.js and npm...'
node --version
npm --version

Write-Host 'Installing official Feishu CLI...'
npm install -g '@larksuite/cli'

$command = Get-Command lark-cli -ErrorAction SilentlyContinue
if (-not $command) {
    throw 'lark-cli was not found on PATH. Open a new PowerShell window and run lark-cli --version.'
}

$cliDir = Split-Path -Parent $command.Source
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $cliDir) {
    [Environment]::SetEnvironmentVariable('Path', (($userPath.TrimEnd(';') + ';' + $cliDir).Trim(';')), 'User')
}

if (-not $SkipOfficialSkills) {
    Write-Host 'Installing official Feishu Agent Skills...'
    npx -y skills add https://open.feishu.cn --skill -y
}

Write-Host 'CLI version:'
lark-cli --version
Write-Host 'Diagnostics:'
lark-cli doctor
Write-Host ''
Write-Host 'If authentication is missing, run:'
Write-Host '  lark-cli config init --new'
Write-Host '  lark-cli auth login --recommend --no-wait --json'
Write-Host 'Then complete the browser authorization and run:'
Write-Host '  lark-cli auth login --device-code <device_code>'
Write-Host '  lark-cli auth status'
