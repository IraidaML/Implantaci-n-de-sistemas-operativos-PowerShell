$num1 = [int](Read-Host "Primer número")
$num2 = [int](Read-Host "Segundo número")

Write-Host "$num1 + $num2 = $($num1 + $num2)"
Write-Host "$num1 - $num2 = $($num1 - $num2)"
Write-Host "$num1 * $num2 = $($num1 * $num2)"
Write-Host "$num1 / $num2 = $([math]::Round($num1 / $num2, 2))"
Write-Host "Resto de $num1 / $num2 = $($num1 % $num2)"