$productos = @("lechuga", "mandarina", "pepino", "fresas", "tomates")

Write-Host "Hay $($productos.Count) productos"

Write-Host "Primero: $($productos[0])"
Write-Host "Último: $($productos[-1])"

$contador = 1

foreach ($producto in $productos) {
    Write-Host "$contador. $producto"
    $contador++
}

$nuevoProducto = Read-Host "Añade un producto"

$productos += $nuevoProducto

Write-Host "Ahora hay $($productos.Count) productos"