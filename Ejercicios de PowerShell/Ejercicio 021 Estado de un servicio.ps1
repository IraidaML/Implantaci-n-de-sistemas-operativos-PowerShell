$NombreServicio = Read-Host "Nombre del servicio"

$Servicio = Get-Service -Name $NombreServicio -ErrorAction SilentlyContinue

if ($null -ne $Servicio) {

    Write-Host "Servicio: $($Servicio.DisplayName)"

    if ($Servicio.Status -eq "Running") {
        Write-Host "Estado: EN MARCHA" -ForegroundColor Green
    }
    else {
        Write-Host "Estado: PARADO" -ForegroundColor Red
    }
}
else {
    Write-Host "El servicio no existe"
}

$ServiciosMarcha = (Get-Service | Where-Object { $_.Status -eq "Running" }).Count
$ServiciosParados = (Get-Service | Where-Object { $_.Status -eq "Stopped" }).Count

Write-Host "Servicios en marcha: $ServiciosMarcha"
Write-Host "Servicios parados: $ServiciosParados"