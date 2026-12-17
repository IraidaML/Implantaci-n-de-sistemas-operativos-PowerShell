$notas = @(6, 8, 4, 9, 7)

$suma = 0
$aprobadas = 0

foreach ($nota in $notas) {
    $suma += $nota

    if ($nota -ge 5) {
        $aprobadas++
    }
}

$media = $suma / $notas.Count

Write-Host "Suma: $suma"
Write-Host "Media: $media"
Write-Host "Aprobadas: $aprobadas de $($notas.Count)"

$estadisticas = $notas | Measure-Object -Average -Maximum -Minimum

Write-Host "Comprobación con Measure-Object -> media $($estadisticas.Average), máxima $($estadisticas.Maximum), mínima $($estadisticas.Minimum)"
