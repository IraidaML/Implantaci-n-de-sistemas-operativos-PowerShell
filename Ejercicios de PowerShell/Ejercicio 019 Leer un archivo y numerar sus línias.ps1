# Crear el archivo con 5 nombres
$Nombres = @(
    "Ana"
    "Iraida"
    "Alberto"
    "Vanessa"
    "Andres"
)

Set-Content -Path "nombres.txt" -Value $Nombres

# Leer el archivo
$Lineas = Get-Content "nombres.txt"

# Mostrar líneas numeradas
$Contador = 1

foreach ($Linea in $Lineas) {
    Write-Host "$Contador`: $Linea"
    $Contador++
}

# Contar líneas
Write-Host "El archivo tiene $($Lineas.Count) lineas"

# Contar nombres que empiezan por A
$EmpiezanPorA = ($Lineas | Where-Object { $_ -like "A*" }).Count

Write-Host "Nombres que empiezan por A: $EmpiezanPorA"