[int]$nota = Read-Host "Introduce la nota (0-10)"

if (($nota -lt 0) -or ($nota -gt 10)) {
    Write-Host "Nota no válida" -ForegroundColor Red
}
elseif ($nota -lt 5) {
    Write-Host "Calificación: Suspenso"
}
elseif ($nota -le 6) {
    Write-Host "Calificación: Aprobado"
}
elseif ($nota -le 8) {
    Write-Host "Calificación: Notable"
}
else {
    Write-Host "Calificación: Sobresaliente"
}