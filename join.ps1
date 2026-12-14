$ErrorActionPreference = "Stop"
$name = "Qwen3.5-4B-Q4_K_M.gguf"
$expected = "a9d0a3e1d8c91732a3812becd31f8d4a8ff57414903f226306069f0437e2ac50"

$out = [IO.File]::Create((Join-Path $PWD $name))
try {
    foreach ($i in 1, 2) {
        $part = Join-Path $PWD "$name.part$i"
        if (-not (Test-Path $part)) { throw "Falta $part" }
        $in = [IO.File]::OpenRead($part)
        try { $in.CopyTo($out) } finally { $in.Close() }
    }
} finally { $out.Close() }

$got = (Get-FileHash $name -Algorithm SHA256).Hash.ToLower()
if ($got -ne $expected) { Remove-Item $name; throw "SHA-256 no coincide: $got" }
Write-Host "OK: $name ($((Get-Item $name).Length) bytes, SHA-256 verificado)"
