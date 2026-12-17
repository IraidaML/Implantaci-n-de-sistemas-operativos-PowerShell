do {
    $numero1 = Read-Host "Dividendo (o 'salir')"

    if ($numero1 -ne "salir") {

        try {
            $dividendo = [double]$numero1

            $numero2 = Read-Host "Divisor"
            $divisor = [double]$numero2

            if ($divisor -eq 0) {
                throw "no se puede dividir entre cero."
            }

            $resultado = $dividendo / $divisor
            Write-Host "Resultado: $resultado"

        }
        catch {
            if ($_.Exception.Message -eq "no se puede dividir entre cero.") {
                Write-Host "Error: no se puede dividir entre cero."
            }
            else {
                Write-Host "Error: lo que has escrito no es un numero."
            }
        }
        finally {
            Write-Host "Fin del calculo"
        }
    }

} until ($numero1 -eq "salir")

Write-Host "Adios"