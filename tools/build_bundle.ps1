param(
    [string]$OutputPath,
    [switch]$VerifyOnly
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function New-QuietTraceArchive([string]$Base, [System.IO.FileInfo[]]$Files) {
    $memory = [IO.MemoryStream]::new()
    try {
        $archive = [IO.Compression.ZipArchive]::new($memory, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            foreach ($file in ($Files | Sort-Object FullName)) {
                if ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Linked file: $($file.FullName)" }
                $name = [IO.Path]::GetRelativePath($Base, $file.FullName).Replace('\','/')
                if ($name.StartsWith('../') -or $name.StartsWith('/')) { throw 'File outside archive root' }
                $entry = $archive.CreateEntry($name, [IO.Compression.CompressionLevel]::Optimal)
                $entry.LastWriteTime = [DateTimeOffset]::new(2000,1,1,0,0,0,[TimeSpan]::Zero)
                $target = $entry.Open()
                try {
                    $source = $file.OpenRead()
                    try { $source.CopyTo($target) } finally { $source.Dispose() }
                } finally { $target.Dispose() }
            }
        } finally { $archive.Dispose() }
        return ,$memory.ToArray()
    } finally { $memory.Dispose() }
}
function Get-QuietTraceHash([byte[]]$Bytes) {
    return [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($Bytes)).ToLowerInvariant()
}
$meta = Get-Content -Raw -LiteralPath (Join-Path $root 'pack.mcmeta') | ConvertFrom-Json
if (($meta.pack.min_format -join '.') -ne '121.0' -or ($meta.pack.max_format -join '.') -ne '121.0') { throw 'Unexpected datapack format' }
$resourceRoot = Join-Path $root 'resource-pack'
$resourceMeta = Get-Content -Raw -LiteralPath (Join-Path $resourceRoot 'pack.mcmeta') | ConvertFrom-Json
if (($resourceMeta.pack.min_format -join '.') -ne '97.1' -or ($resourceMeta.pack.max_format -join '.') -ne '97.1') { throw 'Unexpected resource pack format' }
$reference = Join-Path $root 'reference-assets/watcher/2024_02_20_full-black-skin-with-white-eyes-22347373.png'
$texture = Join-Path $resourceRoot 'assets/quiet_trace/textures/entity/watcher.png'
if ((Get-FileHash -LiteralPath $reference).Hash -ne (Get-FileHash -LiteralPath $texture).Hash) { throw 'Watcher texture differs from source' }
$dataFiles = @((Get-Item -LiteralPath (Join-Path $root 'pack.mcmeta'))) + @(Get-ChildItem -LiteralPath (Join-Path $root 'data') -File -Recurse)
$resourceFiles = @(Get-Item -LiteralPath (Join-Path $resourceRoot 'pack.mcmeta')) + @(Get-ChildItem -LiteralPath (Join-Path $resourceRoot 'assets') -File -Recurse)
[byte[]]$dataZip = New-QuietTraceArchive $root $dataFiles
[byte[]]$resourceZip = New-QuietTraceArchive $resourceRoot $resourceFiles
$manifest = @{
    status = 'review candidate'
    minecraft = '26.3'
    datapack_sha256 = Get-QuietTraceHash $dataZip
    resource_pack_sha256 = Get-QuietTraceHash $resourceZip
} | ConvertTo-Json
if ($VerifyOnly) { Write-Output $manifest; return }
if (!$OutputPath) { throw 'Supply -OutputPath or -VerifyOnly' }
$instructions = @'
Quiet Trace review candidate for Minecraft Java 26.3

Install QuietTrace-datapack.zip in the world's datapacks directory.
Back up the world and review placement safety before installation.
The datapack works without the optional resource pack.

Install QuietTrace-resource-pack.zip in the client's resourcepacks directory.
Enable it on every observing client before an administrator runs
/function quiet_trace:admin/watcher_texture_on
Run /function quiet_trace:admin/watcher_texture_off before a client without it joins.
The server-wide switch cannot detect client acceptance. No hosting is configured.

Human visual, audio, multiplayer and release acceptance remain required.
'@
$memory = [IO.MemoryStream]::new()
try {
    $archive = [IO.Compression.ZipArchive]::new($memory, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        foreach ($part in @(
            @{Name='QuietTrace-datapack.zip'; Bytes=$dataZip},
            @{Name='QuietTrace-resource-pack.zip'; Bytes=$resourceZip},
            @{Name='manifest.json'; Bytes=[Text.Encoding]::UTF8.GetBytes($manifest)},
            @{Name='INSTALL.txt'; Bytes=[Text.Encoding]::UTF8.GetBytes($instructions)}
        )) {
            $entry = $archive.CreateEntry($part.Name, [IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = [DateTimeOffset]::new(2000,1,1,0,0,0,[TimeSpan]::Zero)
            $target = $entry.Open()
            try { $target.Write($part.Bytes, 0, $part.Bytes.Length) } finally { $target.Dispose() }
        }
    } finally { $archive.Dispose() }
    $output = [IO.File]::Open($OutputPath, [IO.FileMode]::CreateNew)
    try { $memory.Position = 0; $memory.CopyTo($output) } finally { $output.Dispose() }
} finally { $memory.Dispose() }
Write-Output "Created review bundle $OutputPath"
