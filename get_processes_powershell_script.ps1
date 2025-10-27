# PowerShell script to get list of processes and save to a file with random name
# Note: This script might not run in environments where PowerShell is not installed
$processes = Get-Process
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$processes | Out-File -FilePath $randomFileName
Write-Host "Process list saved to $randomFileName"