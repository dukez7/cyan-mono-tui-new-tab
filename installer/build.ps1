# Builds dist/Cyan-Mono-Setup.exe with the C# compiler that ships with Windows; the CSS and user.js are embedded.
param([string]$Version = '0.0.0')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
New-Item -ItemType Directory -Force "$root\dist" | Out-Null
# SignPath checks these file attributes on every signed build
$info = "$root\dist\AssemblyInfo.cs"
Set-Content -Encoding utf8 $info @"
[assembly: System.Reflection.AssemblyTitle("Cyan Mono Setup")]
[assembly: System.Reflection.AssemblyProduct("Cyan Mono")]
[assembly: System.Reflection.AssemblyCopyright("Copyright (c) 2026 dukez7")]
[assembly: System.Reflection.AssemblyVersion("$Version")]
[assembly: System.Reflection.AssemblyFileVersion("$Version")]
"@
& "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /optimize /codepage:65001 /win32icon:"$PSScriptRoot\icon.ico" `
    /out:"$root\dist\Cyan-Mono-Setup.exe" `
    /r:System.Windows.Forms.dll /r:System.Drawing.dll `
    /resource:"$root\chrome\userChrome.css,userChrome.css" `
    /resource:"$root\chrome\userContent.css,userContent.css" `
    /resource:"$root\user.js,user.js" `
    "$PSScriptRoot\Setup.cs" $info
if ($LASTEXITCODE) { throw "csc failed with exit code $LASTEXITCODE" }
Write-Host "Built $root\dist\Cyan-Mono-Setup.exe"
