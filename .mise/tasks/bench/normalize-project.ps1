#!/usr/bin/env pwsh
#MISE description="Normalize benchmark project file"

$ErrorActionPreference = "Stop"

$path = Join-Path $env:MISE_PROJECT_ROOT "benchmarks/lua/au2math_bench.aup2"

$content = [System.IO.File]::ReadAllText($path)
$content = $content -replace '(?m)^file=.*$', 'file=C:\au2math_bench.aup2'

[System.IO.File]::WriteAllText(
    $path,
    $content,
    [System.Text.UTF8Encoding]::new($false)
)
