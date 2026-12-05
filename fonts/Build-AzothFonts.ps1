param(
    [Parameter(Mandatory = $true)]
    [string] $ClientPath
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$client = (Resolve-Path -LiteralPath $ClientPath).Path
$sourcePath = Join-Path $client 'assets\zz_azoth_idiomas.pak'
$patchPath = Join-Path $PSScriptRoot 'nimbus-cyrillic.json'
$outputPath = Join-Path $PSScriptRoot 'zzz_azoth_nimbus_cyrillic.pak'
$temporaryPath = "$outputPath.$([Guid]::NewGuid().ToString('N')).tmp"
$patches = Get-Content -LiteralPath $patchPath -Raw | ConvertFrom-Json

function Get-BytesHash([byte[]] $Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { [BitConverter]::ToString($sha.ComputeHash($Bytes)).Replace('-', '') }
    finally { $sha.Dispose() }
}

$source = [IO.Compression.ZipFile]::OpenRead($sourcePath)
try {
    $output = [IO.Compression.ZipFile]::Open($temporaryPath, 'Create')
    try {
        foreach ($patch in $patches) {
            $entryName = "lyshineui/fonts/$($patch.name)"
            $entry = $source.GetEntry($entryName)
            if ($null -eq $entry) { throw "Missing font in Azoth client: $entryName" }
            $originalStream = [IO.MemoryStream]::new()
            $entryStream = $entry.Open()
            try {
                $entryStream.CopyTo($originalStream)
                $original = $originalStream.ToArray()
            } finally {
                $entryStream.Dispose()
                $originalStream.Dispose()
            }
            if ((Get-BytesHash $original) -ne $patch.original) {
                throw "Unsupported Azoth font build: $entryName"
            }

            $modifiedStream = [IO.MemoryStream]::new()
            try {
                foreach ($command in $patch.commands) {
                    if ($command.PSObject.Properties['data']) {
                        $data = [Convert]::FromBase64String($command.data)
                        $modifiedStream.Write($data, 0, $data.Length)
                    } else {
                        $modifiedStream.Write($original, $command.offset, $command.length)
                    }
                }
                $modified = $modifiedStream.ToArray()
            } finally {
                $modifiedStream.Dispose()
            }
            if ((Get-BytesHash $modified) -ne $patch.modified) {
                throw "Font patch checksum mismatch: $entryName"
            }

            $outputEntry = $output.CreateEntry($entryName, 'NoCompression').Open()
            try { $outputEntry.Write($modified, 0, $modified.Length) }
            finally { $outputEntry.Dispose() }
        }
    } finally {
        $output.Dispose()
    }

    Move-Item -LiteralPath $temporaryPath -Destination $outputPath -Force
    Write-Output $outputPath
} finally {
    $source.Dispose()
    if (Test-Path -LiteralPath $temporaryPath) { Remove-Item -LiteralPath $temporaryPath }
}
