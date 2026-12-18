# Clone the agent-context framework into .\agent-context. Run it from your workspace root.
#
# Usage: install.ps1 [-Lang en|id]   en = branch main (default), id = Indonesian
#        install.ps1 -Install        copy this script to ~\.local\bin\agent-context-install.ps1
# Set $env:AGENT_CONTEXT_REPO to clone from another URL.
#
# Uses throw/return instead of exit, so running it as a script block from irm does not close
# the user's PowerShell window.
param(
    [ValidateSet('en', 'id')] [string] $Lang = 'en',
    [switch] $Install
)
$ErrorActionPreference = 'Stop'

$binDir = Join-Path $HOME '.local\bin'
$installed = Join-Path $binDir 'agent-context-install.ps1'

if ($Install) {
    if (-not $PSCommandPath) {
        throw '-Install must run from a file, e.g. powershell -ExecutionPolicy Bypass -File agent-context\install.ps1 -Install'
    }
    New-Item -ItemType Directory -Force -Path $binDir | Out-Null
    if ($PSCommandPath -ne $installed) {
        Copy-Item -Force -LiteralPath $PSCommandPath -Destination $installed
    }
    Write-Host "Installed $installed"
    $inPath = ($env:Path -split ';') | Where-Object { $_.TrimEnd('\') -eq $binDir }
    if (-not $inPath) {
        Write-Host "$binDir is not in your PATH yet. Add it, then open a new terminal:"
        Write-Host "  [Environment]::SetEnvironmentVariable('Path', `"$binDir;`" + [Environment]::GetEnvironmentVariable('Path', 'User'), 'User')"
    }
    Write-Host 'If PowerShell refuses to run scripts, allow local scripts once with:'
    Write-Host '  Set-ExecutionPolicy -Scope CurrentUser RemoteSigned'
    return
}

$branch = if ($Lang -eq 'id') { 'id' } else { 'main' }
$repo = if ($env:AGENT_CONTEXT_REPO) { $env:AGENT_CONTEXT_REPO } else { 'https://github.com/imakin/agent-context.git' }
$target = Join-Path (Get-Location).Path 'agent-context'
if (Test-Path -LiteralPath $target) {
    throw "$target already exists; not overwriting it"
}

Write-Host "Cloning agent-context (branch $branch) into $target"
git clone --branch $branch $repo $target
if ($LASTEXITCODE -ne 0) { throw 'git clone failed' }
git -C $target remote rename origin original-repo
if ($LASTEXITCODE -ne 0) { throw 'git remote rename failed' }

Write-Host @"

Done. The remote "original-repo" points to the framework.
- Keep your context in your own private repository:
    git -C agent-context remote add origin <your-private-repo-url>
    git -C agent-context push -u origin HEAD
- Pull framework updates later:
    git -C agent-context pull original-repo $branch
Next: read agent-context\PROMPTS.md and start your agent with prompt #1.
"@

if (-not (Test-Path -LiteralPath $installed)) {
    Write-Host @"

Tip: install this script as the command agent-context-install.ps1, so you can set up the
next workspace with just "agent-context-install.ps1":
    powershell -ExecutionPolicy Bypass -File agent-context\install.ps1 -Install
"@
}
