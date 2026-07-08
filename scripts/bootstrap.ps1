<#
.SYNOPSIS
    Bootstrap script for QuantResearchLab.

.DESCRIPTION
    Creates the initial project directory structure and placeholder files.

.NOTES
    Author : Ajith KS & ChatGPT
    Project: QuantResearchLab
#>

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "      QuantResearchLab Bootstrap"
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$folders = @(
    ".github",
    ".github\workflows",

    "analytics",
    "backtest",
    "broker",
    "config",
    "core",
    "data",
    "docs",
    "execution",
    "features",
    "indicators",
    "models",
    "outputs",
    "research",
    "research\benchmarks",
    "research\experiments",
    "research\notes",
    "research\papers",
    "research\summaries",
    "runs",
    "scripts",
    "sentiment",
    "strategies",
    "tests",
    "utils",
    "visualization"
)

$files = @(
    ".gitignore",
    ".env.example",
    "README.md",
    "ROADMAP.md",
    "DECISIONS.md",
    "CHANGELOG.md",
    "LICENSE",
    "pyproject.toml",
    "requirements.txt",
    "main.py"
)

Write-Host "Creating folders..." -ForegroundColor Yellow

foreach ($folder in $folders) {

    if (!(Test-Path $folder)) {

        New-Item `
            -ItemType Directory `
            -Path $folder `
            | Out-Null

        Write-Host "  [+] $folder"

    }
    else {

        Write-Host "  [=] $folder already exists"

    }

}

Write-Host ""
Write-Host "Creating files..." -ForegroundColor Yellow

foreach ($file in $files) {

    if (!(Test-Path $file)) {

        New-Item `
            -ItemType File `
            -Path $file `
            | Out-Null

        Write-Host "  [+] $file"

    }
    else {

        Write-Host "  [=] $file already exists"

    }

}

Write-Host ""
Write-Host "Creating .gitkeep files..." -ForegroundColor Yellow

foreach ($folder in $folders) {

    $gitkeep = Join-Path $folder ".gitkeep"

    if (!(Test-Path $gitkeep)) {

        New-Item `
            -ItemType File `
            -Path $gitkeep `
            | Out-Null

    }

}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host " Bootstrap completed successfully!"
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""