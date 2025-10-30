#!/bin/bash

# Função para obter informações do sistema e salvar em um arquivo com nome aleatório
get_system_info() {
    # Gerar nome aleatório para o arquivo
    random_filename="system_info_$(date +%Y%m%d_%H%M%S)_${RANDOM}.txt"
    
    # Coletar informações do sistema
    {
        echo "Informações do Sistema"
        echo "======================"
        echo "Nome do Computador: $(hostname)"
        echo "Usuário: $(whoami)"
        echo "Sistema Operacional: $(uname -s)"
        echo "Versão do Sistema: $(uname -r)"
        echo "Arquitetura: $(uname -m)"
        echo "Plataforma: $(uname -i)"
        echo "Data e Hora: $(date)"
        echo ""
        echo "Informações de Memória:"
        if command -v free &> /dev/null; then
            free -h
        else
            echo "Memória total: $(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
        fi
        echo ""
        echo "Informações de CPU:"
        echo "Modelo: $(grep 'model name' /proc/cpuinfo | head -n1 | cut -d':' -f2 | xargs)"
        echo "Cores: $(nproc)"
        echo ""
        echo "Espaço em Disco:"
        df -h
        echo ""
        echo "Uptime: $(uptime)"
    } > "$random_filename"
    
    echo "Informações do sistema salvas em: $random_filename"
    
    # Retornar o caminho do arquivo criado
    echo "$random_filename"
}

# Chamar a função
get_system_info