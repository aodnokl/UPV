
param(
    [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)]
    [string[]]$Packages
)

# Start searching from current directory
$Dir = (Get-Location).Path
$Python = $null
$ProjectDir = $null

# Find nearest parent containing a venv
while ($true) {

    $Candidate = Join-Path $Dir "venv\Scripts\python.exe"
    $CandidateHidden = Join-Path $Dir ".venv\Scripts\python.exe"

    if (Test-Path $Candidate) {
        $Python = $Candidate
        $ProjectDir = $Dir
        break
    }

    if (Test-Path $CandidateHidden) {
        $Python = $CandidateHidden
        $ProjectDir = $Dir
        break
    }

    $Parent = Split-Path $Dir -Parent

    if (-not $Parent -or $Parent -eq $Dir) {
        Write-Host "Error: No virtual environment found!"
        exit 1
    }

    $Dir = $Parent
}

Write-Host "Project: $ProjectDir"
Write-Host "Installing: $Packages"

# Install packages
& $Python -m pip install @Packages

if ($LASTEXITCODE -ne 0) {
    Write-Host "Installation failed!"
    exit $LASTEXITCODE
}

# Freeze installed packages
$Requirements = Join-Path $ProjectDir "requirements.txt"
$TempFile = "$Requirements.tmp"

$Frozen = & $Python -m pip freeze

if ($LASTEXITCODE -ne 0) {
    Write-Host "Could not update requirements!"
    exit $LASTEXITCODE
}

$Frozen | Set-Content -Path $TempFile -Encoding utf8

Move-Item -Force $TempFile $Requirements

Write-Host "Successfully updated $Requirements"

