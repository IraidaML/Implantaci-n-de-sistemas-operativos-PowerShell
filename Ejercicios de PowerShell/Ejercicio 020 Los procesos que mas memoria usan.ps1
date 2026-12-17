# Mostrar los 5 procesos que más memoria consumen

Get-Process |
    Sort-Object WorkingSet -Descending |
    Select-Object -First 5 `
        Name,
        Id,
        @{Name="MemoriaMB"; Expression={ [math]::Round($_.WorkingSet / 1MB, 1) }}

# Contar todos los procesos
$TotalProcesos = Get-Process | Measure-Object

Write-Host ""
Write-Host "Procesos en ejecucion: $($TotalProcesos.Count)"
