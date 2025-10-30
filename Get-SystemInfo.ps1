function Get-SystemInfo {
    <#
    .SYNOPSIS
        Obtém informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função coleta várias informações do sistema como nome do computador, 
        sistema operacional, processador, memória RAM, e armazena essas informações 
        em um arquivo de texto com um nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo
        # Gera um arquivo com informações do sistema e nome aleatório
    #>
    
    # Coletar informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OperatingSystem = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        OSVersion = (Get-WmiObject -Class Win32_OperatingSystem).Version
        OSArchitecture = (Get-WmiObject -Class Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = [math]::Round((Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
        FreePhysicalMemory = [math]::Round((Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)
        Processor = (Get-WmiObject -Class Win32_Processor).Name
        TotalVisibleMemorySize = [math]::Round((Get-WmiObject -Class Win32_OperatingSystem).TotalVisibleMemorySize / 1MB, 2)
        LastBootUpTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-WmiObject -Class Win32_OperatingSystem).LocalDateTime
    }
    
    # Gerar nome aleatório para o arquivo
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 99999) + ".txt"
    
    # Caminho completo do arquivo
    $filePath = Join-Path $PWD $randomFileName
    
    # Converter as informações para string e salvar no arquivo
    $output = "Informações do Sistema`n"
    $output += "=" * 50 + "`n"
    foreach ($key in $systemInfo.Keys) {
        $output += "$key`: $($systemInfo[$key])`n"
    }
    
    # Salvar as informações no arquivo
    $output | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $filePath"
    
    # Retornar o caminho do arquivo criado
    return $filePath
}

# Exemplo de uso da função (descomente a linha abaixo para testar quando executar no PowerShell)
# Get-SystemInfo