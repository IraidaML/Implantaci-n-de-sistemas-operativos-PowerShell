$contrasena = Read-Host "Escribe una contraseña"

[bool]$valida = $true

if ($contrasena.Length -lt 8) {
    Write-Host "- Debe tener al menos 8 caracteres"
    $valida = $false
}

if (-not ($contrasena -match "\d")) {
    Write-Host "- Le falta al menos un número"
    $valida = $false
}

if (-not ($contrasena -cmatch "[A-Z]")) {
    Write-Host "- Le falta al menos una letra mayúscula"
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}
else {
    Write-Host "Contraseña NO válida"
}
