[int]$dia = Read-Host "Número del día (1-7)"

if (($dia -ge 1) -and ($dia -le 7)) {
    switch ($dia) {
        1 { Write-Host "Lunes" }
        2 { Write-Host "Martes" }
        3 { Write-Host "Miércoles" }
        4 { Write-Host "Jueves" }
        5 { Write-Host "Viernes" }
        6 {
            Write-Host "Sábado"
            Write-Host "¡Es fin de semana!"
        }
        7 {
            Write-Host "Domingo"
            Write-Host "¡Es fin de semana!"
        }
    }
}
else {
    Write-Host "Número no válido"
}