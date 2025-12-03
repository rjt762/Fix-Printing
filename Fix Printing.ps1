Write-Host "Stopping spooler service..."
Stop-Service -Name "spooler"
Write-Host "Done!"
Write-Host ""

Write-Host "Clearing printer queue..."
Remove-Item -Force -Path "$env:SystemRoot\System32\spool\printers\*"
Write-Host "Printer queue cleared!"
Write-Host ""

Write-Host "Restarting spooler service..."
Start-Service -Name "spooler"
Write-Host "Done!"
Write-Host ""

Write-Host "Spooler has been restarted and print queue has been cleared. Please attempt your print job again"
Pause

