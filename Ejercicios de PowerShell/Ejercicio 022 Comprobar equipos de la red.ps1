$equipos = @("127.0.0.1", "192.168.1.1", "8.8.8.8", "192.168.1.250")

$contador = 0

Write-Host "Comprobando $($equipos.Count) equipos..."

foreach ($equipo in $equipos) {

    if (Test-Connection -ComputerName $equipo -Count 1 -Quiet) {
        Write-Host "$equipo responde" -ForegroundColor Green
        $contador++
    }
    else {
        Write-Host "$equipo no responde" -ForegroundColor Red
    }
}

Write-Host "Han respondido $contador de $($equipos.Count) equipos"