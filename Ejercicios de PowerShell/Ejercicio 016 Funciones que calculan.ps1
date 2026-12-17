function Get-AreaRectangulo {
    param (
        [double]$Base,
        [double]$Altura
    )

    return $Base * $Altura
}

function Get-AreaCirculo {
    param (
        [double]$Radio
    )

    $Area = [math]::PI * [math]::Pow($Radio, 2)
    return [math]::Round($Area, 2)
}

# Pedir datos del rectangulo
$Base = [double](Read-Host "Base del rectangulo")
$Altura = [double](Read-Host "Altura del rectangulo")

# Calcular area del rectangulo
$AreaRectangulo = Get-AreaRectangulo -Base $Base -Altura $Altura


Write-Host "Area del rectangulo: $AreaRectangulo"

# Se piden los datos del circulo
$Radio = [double](Read-Host "Radio del circulo")

# Para calcular el area del circulo
$AreaCirculo = Get-AreaCirculo -Radio $Radio

# Para ver el resultado
Write-Host "Area del circulo: $AreaCirculo"