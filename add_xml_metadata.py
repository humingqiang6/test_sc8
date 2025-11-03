import xml.etree.ElementTree as ET
import random
import string
from xml.dom import minidom

def generate_random_filename(extension="xml"):
    """Gera um nome de arquivo aleatório com a extensão especificada."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{extension}"

def add_metadata_to_xml():
    # Cria um elemento raiz
    root = ET.Element("data")

    # Adiciona alguns elementos filho com texto
    item1 = ET.SubElement(root, "item")
    item1.text = "Conteúdo do item 1"

    item2 = ET.SubElement(root, "item")
    item2.text = "Conteúdo do item 2"

    # Adiciona atributos de metadados aos elementos
    item1.set("id", "001")
    item1.set("type", "text")
    item1.set("created", "2023-01-01")

    item2.set("id", "002")
    item2.set("type", "text")
    item2.set("created", "2023-01-02")

    # Gera um nome de arquivo aleatório
    filename = generate_random_filename()

    # Converte o ElementTree para string para formatar bonitinho
    rough_string = ET.tostring(root, 'unicode')
    reparsed = minidom.parseString(rough_string)
    pretty_xml = reparsed.toprettyxml(indent="  ")

    # Salva o XML em um arquivo com nome aleatório
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(pretty_xml)

    print(f"XML salvo em: {filename}")
    return filename

if __name__ == "__main__":
    add_metadata_to_xml()