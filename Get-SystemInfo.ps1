# Função para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfo {
    # Obtém informações detalhadas do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        Architecture = (Get-WmiObject -Class Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
        Cpu = (Get-WmiObject -Class Win32_Processor).Name
        LastBootTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-WmiObject -Class Win32_OperatingSystem).LocalDateTime
    }
    
    # Gera um nome de arquivo aleatório
    $randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
    
    # Caminho completo do arquivo
    $filePath = Join-Path -Path $PWD -ChildPath $randomFileName
    
    # Converte as informações do sistema em string e salva no arquivo
    $output = "Informações do Sistema`n"
    $output += "=" * 50 + "`n"
    foreach ($key in $systemInfo.Keys) {
        $output += "$key = $($systemInfo[$key])`n"
    }
    
    $output | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $filePath"
    
    return $filePath
}

# Chama a função para testar
Get-SystemInfo