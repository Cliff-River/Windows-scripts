using namespace System.IO

param (
    [string]$Name
)

$ignore = [Path]::Combine($PWD, ".gitignore")
if ($PSBoundParameters.ContainsKey('Name') -eq $false) {
    New-Item $ignore -Force | Out-Null
    return
}

$name_ext = "$Name.gitignore"
$path = [Path]::Combine($PSScriptRoot, "gitignore", $name_ext)
if (Test-Path $path) {
    Copy-Item $path $ignore
}
else {
    $path = Get-ChildItem ([Path]::Combine($PSScriptRoot, "gitignore", "community")) $name_ext -Recurse | Select-Object -First 1
    if ($path) {
        Write-Host "Information: " -NoNewline -ForegroundColor Green
        Write-Host "gitignore file is come from community"
        Copy-Item $path $ignore
    }
    else {
        Write-Error "Fatal: No git ignore file for $Name";
    }
}