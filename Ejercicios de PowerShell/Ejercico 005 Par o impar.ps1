$num = Read-Host "Escribe un número"

if (($num % 2) -eq 0) {
    Write-Host "El número $num es PAR"
}
else {
    Write-Host "El número $num es IMPAR"
}