# Cripta il webhook Discord dentro template.cs (AES-256 + PBKDF2).
# Il link NON viene salvato in chiaro: nel file resta solo il blocco cifrato.
$ErrorActionPreference = 'Stop'
$path = Join-Path $PSScriptRoot 'template.cs'
if (-not (Test-Path $path)) { Write-Host 'template.cs non trovato nella stessa cartella.'; exit 1 }

$url = (Read-Host 'Incolla il link del webhook Discord').Trim()
if (-not $url.StartsWith('https://discord.com/api/webhooks/')) { Write-Host 'Link non valido.'; exit 1 }

$s1 = Read-Host 'Scegli la password' -AsSecureString
$s2 = Read-Host 'Ripeti la password' -AsSecureString
$p1 = [Runtime.InteropServices.Marshal]::PtrToStringBSTR([Runtime.InteropServices.Marshal]::SecureStringToBSTR($s1))
$p2 = [Runtime.InteropServices.Marshal]::PtrToStringBSTR([Runtime.InteropServices.Marshal]::SecureStringToBSTR($s2))
if ($p1 -ne $p2 -or $p1.Length -eq 0) { Write-Host 'Le password non coincidono.'; exit 1 }

$rng  = [Security.Cryptography.RandomNumberGenerator]::Create()
$salt = New-Object byte[] 16; $rng.GetBytes($salt)
$iv   = New-Object byte[] 16; $rng.GetBytes($iv)

$kdf = New-Object Security.Cryptography.Rfc2898DeriveBytes($p1, $salt, 100000)
$key = $kdf.GetBytes(32)

$aes = [Security.Cryptography.Aes]::Create()
$aes.Key = $key; $aes.IV = $iv
$aes.Mode = [Security.Cryptography.CipherMode]::CBC
$aes.Padding = [Security.Cryptography.PaddingMode]::PKCS7
$plain = [Text.Encoding]::UTF8.GetBytes($url)
$ct = $aes.CreateEncryptor().TransformFinalBlock($plain, 0, $plain.Length)

$blob = New-Object byte[] (32 + $ct.Length)
[Buffer]::BlockCopy($salt, 0, $blob, 0, 16)
[Buffer]::BlockCopy($iv, 0, $blob, 16, 16)
[Buffer]::BlockCopy($ct, 0, $blob, 32, $ct.Length)
$b64 = [Convert]::ToBase64String($blob)

$code = [IO.File]::ReadAllText($path)
$pattern = 'const string EncWebhook = "[^"]*";'
if (-not [regex]::IsMatch($code, $pattern)) { Write-Host 'Riga EncWebhook non trovata in template.cs.'; exit 1 }
$code = [regex]::Replace($code, $pattern, 'const string EncWebhook = "' + $b64 + '";')
[IO.File]::WriteAllText($path, $code, (New-Object Text.UTF8Encoding($false)))
Write-Host 'Fatto: webhook cifrato dentro template.cs. Ora lancia build.bat.'
