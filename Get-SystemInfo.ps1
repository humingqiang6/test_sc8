function Get-SystemInfo {
    <#
    .SYNOPSIS
        Obtém informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função coleta várias informações do sistema como nome do computador, 
        sistema operacional, memória, processador, etc., e as salva em um arquivo 
        de texto com um nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo
        # Gera um arquivo com informações do sistema com nome aleatório
    #>
    
    # Coletando informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OperatingSystem = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
        FreePhysicalMemory = [math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)
        Processor = (Get-CimInstance Win32_Processor).Name -join ', '
        TotalVisibleMemorySize = [math]::Round((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize / 1MB, 2)
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalDateTime = (Get-CimInstance Win32_OperatingSystem).LocalDateTime
        Manufacturer = (Get-CimInstance Win32_ComputerSystem).Manufacturer
        Model = (Get-CimInstance Win32_ComputerSystem).Model
    }
    
    # Gerando nome aleatório para o arquivo
    $randomName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000).ToString("D4") + ".txt"
    
    # Convertendo as informações para string e salvando no arquivo
    $output = "Informações do Sistema - $(Get-Date)`n"
    $output += "=" * 50 + "`n"
    
    foreach ($key in $systemInfo.Keys) {
        $output += "$key : $($systemInfo[$key])`n"
    }
    
    # Salvando no arquivo
    $output | Out-File -FilePath $randomName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomName" -ForegroundColor Green
    return $randomName
}

# Chamar a função para testar (opcional)
# Get-SystemInfo