$Carpeta = "C:\PracticasPS"

if (-not (Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory
    Write-Host "Carpeta creada"
}
else {
    Write-Host "La carpeta ya existe"
}

$Archivo = "$Carpeta\registro.txt"

$FechaHora = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
$Usuario = $env:USERNAME
$Linea = "$FechaHora - Usuario: $Usuario"

Add-Content -Path $Archivo -Value $Linea

Write-Host "Linea añadida al registro"

Write-Host "--- Contenido de registro.txt ---"
Get-Content $Archivo