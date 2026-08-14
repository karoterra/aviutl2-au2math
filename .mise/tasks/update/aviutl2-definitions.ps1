#!/usr/bin/env pwsh
#MISE description="Update AviUtl2 definitions for LuaLS"

$ErrorActionPreference = "Stop"

$dir = Join-Path $env:MISE_PROJECT_ROOT "tests/lua/definitions"
$url = "https://raw.githubusercontent.com/karoterra/lua_aviutl_definitions/feat/aviutl2/aviutl2.lua"

New-Item -ItemType Directory -Force -Path $dir | Out-Null

Invoke-WebRequest `
    -Uri $url `
    -OutFile (Join-Path $dir "aviutl2.lua")

Write-Host "Updated AviUtl2 definitions"
