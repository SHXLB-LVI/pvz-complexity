$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root 'build'
$paper = Join-Path $root 'paper'
[void](New-Item -ItemType Directory -Path $build -Force)
Push-Location -LiteralPath $paper
try {
    for ($pass = 1; $pass -le 2; $pass++) {
        xelatex -interaction=nonstopmode -halt-on-error -file-line-error "-output-directory=$build" main.tex
        if ($LASTEXITCODE -ne 0) {
            throw "XeLaTeX failed on pass $pass. See build/main.log."
        }
    }
    Copy-Item -LiteralPath (Join-Path $build 'main.pdf') -Destination (Join-Path $paper 'pvz-complexity.pdf') -Force
} finally {
    Pop-Location
}
