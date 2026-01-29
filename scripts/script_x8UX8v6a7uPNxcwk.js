/**
 * Script JavaScript que manipula o DOM para alterar o texto de um elemento
 * 
 * Este script busca um elemento pelo seu ID e altera seu conteúdo de texto.
 * Pode ser usado em páginas HTML para atualizar dinamicamente o conteúdo.
 */

// Função para alterar o texto de um elemento pelo ID
function alterarTextoElemento(idElemento, novoTexto) {
    // Busca o elemento no DOM
    const elemento = document.getElementById(idElemento);
    
    if (elemento) {
        // Altera o texto do elemento
        elemento.textContent = novoTexto;
        console.log(`Texto do elemento "${idElemento}" alterado com sucesso!`);
        return true;
    } else {
        console.error(`Elemento com ID "${idElemento}" não encontrado no DOM.`);
        return false;
    }
}

// Função para alterar o texto de um elemento usando seletor CSS
function alterarTextoPorSeletor(seletor, novoTexto) {
    const elemento = document.querySelector(seletor);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto do elemento "${seletor}" alterado com sucesso!`);
        return true;
    } else {
        console.error(`Elemento correspondente ao seletor "${seletor}" não encontrado.`);
        return false;
    }
}

// Função para adicionar um novo elemento ao DOM
function adicionarElemento(containerId, tagName, texto, idNovoElemento) {
    const container = document.getElementById(containerId);
    
    if (container) {
        const novoElemento = document.createElement(tagName);
        novoElemento.textContent = texto;
        
        if (idNovoElemento) {
            novoElemento.id = idNovoElemento;
        }
        
        container.appendChild(novoElemento);
        console.log(`Novo elemento <${tagName}> adicionado ao container "${containerId}"`);
        return novoElemento;
    } else {
        console.error(`Container com ID "${containerId}" não encontrado.`);
        return null;
    }
}

// Exemplo de uso quando o DOM estiver carregado
document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM carregado. O script está pronto para manipular elementos.');
    
    // Exemplo 1: Alterar texto de um elemento existente
    // alterarTextoElemento('meu-id', 'Novo texto com manipulação DOM!');
    
    // Exemplo 2: Adicionar um novo elemento
    // adicionarElemento('conteiner', 'p', 'Este é um elemento adicionado dinamicamente', 'elemento-dinamico');
});

// Exportar funções para uso em módulos (Node.js/ES6 modules)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        alterarTextoElemento,
        alterarTextoPorSeletor,
        adicionarElemento
    };
}
