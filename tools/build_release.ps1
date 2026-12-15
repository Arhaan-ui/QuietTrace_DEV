param([switch]$WriteArchive)
$ErrorActionPreference = "Stop"
$project = Split-Path -Parent $PSScriptRoot
$pack = Get-Content -Raw -LiteralPath (Join-Path $project "pack.mcmeta") | ConvertFrom-Json
if ((@($pack.pack.min_format) -join ".") -ne "121.0" -or (@($pack.pack.max_format) -join ".") -ne "121.0") {
    throw "Expected datapack format 121.0."
}
Add-Type -AssemblyName System.IO.Compression
$stream = [System.IO.MemoryStream]::new()
try {
    $archive = [System.IO.Compression.ZipArchive]::new($stream,[System.IO.Compression.ZipArchiveMode]::Create,$true)
    $rootFiles = @(Get-Item -LiteralPath (Join-Path $project "pack.mcmeta"))
    $payload = @(Get-ChildItem -LiteralPath (Join-Path $project "data") -File -Recurse)
    $files = @($rootFiles + $payload | Sort-Object FullName)
    try {
        foreach ($entryFile in $files) {
            $relativeName = [System.IO.Path]::GetRelativePath($project, $entryFile.FullName).Replace("\","/")
            if ($entryFile.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { throw "Link in payload: $relativeName" }
            $entry = $archive.CreateEntry($relativeName, [System.IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = [DateTimeOffset]::new(2000,1,1,0,0,0,[TimeSpan]::Zero)
            $entryStream = $entry.Open()
            $inputStream = $entryFile.OpenRead()
            try { $inputStream.CopyTo($entryStream) } finally { $inputStream.Dispose(); $entryStream.Dispose() }
        }
    } finally { $archive.Dispose() }

    $stream.Position = 0
    $verified = [System.IO.Compression.ZipArchive]::new($stream,[System.IO.Compression.ZipArchiveMode]::Read,$true)
    try {
        foreach ($zipEntry in $verified.Entries) {
            if ($zipEntry.FullName -ne "pack.mcmeta" -and !$zipEntry.FullName.StartsWith("data/")) { throw "Unexpected archive entry." }
        }
        if (!$verified.GetEntry("pack.mcmeta") -or $verified.Entries.Count -ne $files.Count) { throw "Incomplete archive." }
        Write-Output "Verified $($verified.Entries.Count) entries. $($stream.Length) bytes."
    } finally { $verified.Dispose() }
    $hash = [System.Convert]::ToHexString([System.Security.Cryptography.SHA256]::HashData($stream.ToArray())).ToLowerInvariant()
    Write-Output "SHA-256 $hash"
    if ($WriteArchive) {
        $dest = Join-Path $project "QuietTrace-development.zip"
        $outStream = [System.IO.File]::Open($dest, [System.IO.FileMode]::CreateNew)
        try { $stream.Position = 0; $stream.CopyTo($outStream) } finally { $outStream.Dispose() }
        Write-Output $dest
    }
} finally { $stream.Dispose() }
