
for ($i = 1; $i -le 10; $i++) {
    Write-Host $i
}

Write-Host -NoNewline "Pares: "

for ($i = 2; $i -le 20; $i += 2) {
    Write-Host -NoNewline "$i "
}

Write-Host ""