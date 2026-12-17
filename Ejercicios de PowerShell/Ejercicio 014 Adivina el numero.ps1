$numero = Get-Random -Minimum 1 -Maximum 21
$intentos = 0

Write-Host "He pensado un número del 1 al 20. ¡Adivínalo!"

do {
    [int]$intento = Read-Host "Tu intento"
    $intentos++

    if ($intento -lt $numero) {
        Write-Host "Es mayor"
    }
    elseif ($intento -gt $numero) {
        Write-Host "Es menor"
    }

} until ($intento -eq $numero)

Write-Host "¡Correcto! Lo has adivinado en $intentos intentos."