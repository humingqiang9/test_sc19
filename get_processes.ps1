# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"
$outputFile = Join-Path $PSScriptRoot $randomName

# Get the list of processes and save to the file
Get-Process | Out-File -FilePath $outputFile

Write-Output "Process list saved to: $outputFile"