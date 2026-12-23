# Downloads the current SCMDB data files for Forgeworks > Data Sync > Import from File
$ErrorActionPreference = 'Stop'
$base = 'https://scmdb.net/data'
$dest = Join-Path $HOME 'Downloads'

$live = Invoke-RestMethod "$base/versions.json" | Where-Object { $_.version -match '-live\.' } | Select-Object -First 1
if (-not $live) { throw 'No live game version listed by SCMDB.' }
$version = $live.version
Write-Host "SCMDB game version: $version"

$files = @{
    'crafting_blueprints.json' = "crafting_blueprints-$version.json"
    'crafting_items.json'      = "crafting_items-$version.json"
    'merged.json'              = $live.file
}
foreach ($name in $files.Keys) {
    Invoke-WebRequest "$base/$($files[$name])" -OutFile (Join-Path $dest $name) -UseBasicParsing
    Write-Host "Saved $name"
}
Write-Host "Done. Select all three files in $dest from Import from File."
