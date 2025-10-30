import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a todos os elementos
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        
        # Adiciona timestamp de modificação
        element.set('modified', datetime.now().isoformat())
        
        # Adiciona versão de metadados
        element.set('metadata_version', '1.0')
        
        # Adiciona fonte de dados
        element.set('source', 'python_script')
    
    return root

def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_string}.{extension}"

def main():
    # XML de exemplo
    xml_sample = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>João Silva</name>
        <age>30</age>
        <city>São Paulo</city>
    </person>
    <person>
        <name>Maria Oliveira</name>
        <age>25</age>
        <city>Rio de Janeiro</city>
    </person>
</root>"""
    
    # Adiciona metadados ao XML
    modified_root = add_metadata_attributes(xml_sample)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva o XML modificado no arquivo
    tree = ET.ElementTree(modified_root)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvo em: {filename}")
    
    # Mostra o conteúdo do XML modificado
    ET.indent(modified_root, space="  ", level=0)  # Para melhor visualização (requer Python 3.9+)
    print("\nConteúdo do XML com metadados:")
    print(ET.tostring(modified_root, encoding='unicode'))

if __name__ == "__main__":
    main()