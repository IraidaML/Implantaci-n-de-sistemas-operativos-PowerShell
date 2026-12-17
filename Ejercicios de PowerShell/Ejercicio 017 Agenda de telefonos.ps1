$Agenda = @{
    "Iraida"   = "644191703"
    "Vanessa" = "656764126"
    "Ana" = "669388054"
    "Paco"  = "767877034"
}

Write-Host "--- AGENDA ---"

foreach ($Nombre in $Agenda.Keys) {
    Write-Host "$Nombre : $($Agenda[$Nombre])"
}

$Buscar = Read-Host "Buscar contacto"

if ($Agenda.ContainsKey($Buscar)) {
    Write-Host "Telefono de $Buscar : $($Agenda[$Buscar])"
}
else {
    Write-Host "$Buscar no esta en la agenda."

    $Telefono = Read-Host "Telefono de $Buscar"

    $Agenda[$Buscar] = $Telefono

    Write-Host "Contacto añadido. La agenda tiene $($Agenda.Count) contactos."
}