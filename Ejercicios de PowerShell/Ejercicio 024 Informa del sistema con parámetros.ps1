param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)

if (!(Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory | Out-Null
}

$fecha = Get-Date -Format "yyyy-MM-dd"

$archivoCSV = Join-Path $Carpeta "procesos_$fecha.csv"
$archivoTXT = Join-Path $Carpeta "resumen_$fecha.txt"

$procesos = Get-Process

$procesos |
    Sort-Object CPU -Descending |
    Select-Object -First $Cantidad Name, Id, CPU,
        @{Name="MemoriaMB";Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}} |
    Export-Csv -Path $archivoCSV -NoTypeInformation -Encoding UTF8

$equipo = [Environment]::MachineName
$usuario = [Environment]::UserName
$version = $PSVersionTable.PSVersion
$total = $procesos.Count

$resumen = @"
INFORME DEL SISTEMA

Nombre del equipo: $equipo
Usuario: $usuario
Fecha: $fecha
Version de PowerShell: $version
Numero total de procesos: $total
"@

$resumen | Out-File -FilePath $archivoTXT -Encoding UTF8

Write-Host "Informe creado:"
Write-Host " $archivoCSV"
Write-Host " $archivoTXT"
