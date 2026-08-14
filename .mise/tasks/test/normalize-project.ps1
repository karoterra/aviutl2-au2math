#!/usr/bin/env pwsh
#MISE description="Normalize test project file"

$ErrorActionPreference = "Stop"

$path = Join-Path $env:MISE_PROJECT_ROOT "tests/lua/au2math_test.aup2"

$content = [System.IO.File]::ReadAllText($path)
$content = $content -replace '(?m)^file=.*$', 'file=C:\au2math_test.aup2'

[System.IO.File]::WriteAllText(
    $path,
    $content,
    [System.Text.UTF8Encoding]::new($false)
)
