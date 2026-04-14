import json
import random
import string
from datetime import datetime


def gerar_nome_aleatorio(extensao=".json", tamanho=10):
    """Gera um nome de arquivo aleatório."""
    caracteres = string.ascii_lowercase + string.digits
    nome_aleatorio = ''.join(random.choice(caracteres) for _ in range(tamanho))
    return f"{nome_aleatorio}{extensao}"


def salvar_dados_usuario(dados_usuario, diretorio="./", extensao=".json"):
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        dados_usuario (dict): Dicionário contendo os dados do usuário.
        diretorio (str): Diretório onde o arquivo será salvo (padrão: diretório atual).
        extensao (str): Extensão do arquivo (padrão: .json).
    
    Returns:
        str: Caminho completo do arquivo criado.
    """
    # Valida se é um dicionário
    if not isinstance(dados_usuario, dict):
        raise TypeError("dados_usuario deve ser um dicionário")
    
    # Adiciona metadados ao dicionário
    dados_completos = dados_usuario.copy()
    dados_completos['_data_criacao'] = datetime.now().isoformat()
    dados_completos['_id_usuario'] = gerar_nome_aleatorio(tamanho=8, extensao="")
    
    # Gera nome aleatório para o arquivo
    nome_arquivo = gerar_nome_aleatorio(extensao=extensao)
    caminho_completo = f"{diretorio}{nome_arquivo}"
    
    # Salva o arquivo no formato JSON
    with open(caminho_completo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_completos, arquivo, indent=4, ensure_ascii=False)
    
    print(f"Dados salvos com sucesso em: {caminho_completo}")
    return caminho_completo


# Exemplo de uso
if __name__ == "__main__":
    # Cria dados de exemplo
    usuario = {
        "nome": "João Silva",
        "email": "joao.silva@email.com",
        "idade": 30,
        "cidade": "São Paulo",
        "ativo": True
    }
    
    # Salva os dados em arquivo com nome aleatório
    caminho = salvar_dados_usuario(usuario)
    
    # Exibe o conteúdo salvo
    print("\nConteúdo do arquivo:")
    with open(caminho, 'r', encoding='utf-8') as f:
        print(f.read())
