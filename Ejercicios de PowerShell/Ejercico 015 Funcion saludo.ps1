function Saludar {
    param (
        [string]$Nombre,
        [int]$Hora
    )

    if ($Hora -ge 6 -and $Hora -le 13) {
        Write-Host "Buenos días, $Nombre"
    }
    elseif ($Hora -ge 14 -and $Hora -le 20) {
        Write-Host "Buenas tardes, $Nombre"
    }
    else {
        Write-Host "Buenas noches, $Nombre"
    }
}

Saludar -Nombre "Ana" -Hora 10
Saludar -Nombre "Luis" -Hora 17
Saludar -Nombre "Marta" -Hora 22

Saludar -Nombre "Pablo" -Hora (Get-Date).Hour