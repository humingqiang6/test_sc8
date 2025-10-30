import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def adiciona_metadados_xml(xml_string, metadados=None):
    """
    Adiciona atributos de metadados a elementos XML
    
    Args:
        xml_string: String contendo o XML
        metadados: Dicionário com pares chave-valor para adicionar como atributos
    
    Returns:
        ElementTree com os atributos adicionados
    """
    if metadados is None:
        metadados = {
            'data_criacao': datetime.now().isoformat(),
            'versao': '1.0',
            'fonte': 'script_automatico',
            'id_unico': ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        }
    
    # Parse do XML
    root = ET.fromstring(xml_string)
    
    # Adiciona os metadados como atributos ao elemento raiz
    for chave, valor in metadados.items():
        root.set(chave, str(valor))
    
    # Se quiser adicionar metadados a todos os elementos filhos também
    for elem in root.iter():
        if elem != root:  # Pula o elemento raiz já processado
            for chave, valor in metadados.items():
                # Adiciona um sufixo para diferenciar dos atributos do elemento raiz
                elem.set(f"metadado_{chave}", str(valor))
    
    return ET.ElementTree(root)

def gera_nome_aleatorio(extensao="xml"):
    """Gera um nome de arquivo aleatório"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"xml_com_metadados_{timestamp}_{random_string}.{extensao}"

def main():
    # Exemplo de XML
    xml_exemplo = """<?xml version="1.0" encoding="UTF-8"?>
<dados>
    <pessoa id="1">
        <nome>João Silva</nome>
        <idade>30</idade>
    </pessoa>
    <pessoa id="2">
        <nome>Maria Oliveira</nome>
        <idade>25</idade>
    </pessoa>
</dados>"""
    
    # Adiciona metadados ao XML
    tree = adiciona_metadados_xml(xml_exemplo)
    
    # Gera nome aleatório para o arquivo
    nome_arquivo = gera_nome_aleatorio()
    
    # Salva o XML com metadados em arquivo
    tree.write(nome_arquivo, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvos em: {nome_arquivo}")
    
    # Mostra o conteúdo do arquivo
    print("\nConteúdo do arquivo:")
    with open(nome_arquivo, 'r', encoding='utf-8') as f:
        print(f.read())

if __name__ == "__main__":
    main()