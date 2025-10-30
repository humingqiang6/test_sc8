-- Criando uma tabela com métodos e usando metatable
local minha_tabela = {}
minha_tabela.valor = 0

-- Definindo métodos para a tabela
function minha_tabela:soma(x)
    self.valor = self.valor + x
    return self
end

function minha_tabela:multiplica(x)
    self.valor = self.valor * x
    return self
end

function minha_tabela:imprime()
    print("Valor atual: " .. self.valor)
    return self
end

-- Criando metatable com __index para permitir encadeamento e comportamento personalizado
local meta = {
    __index = minha_tabela,  -- Permite acesso aos métodos
    __add = function(t1, t2)
        local nova_tabela = {valor = t1.valor + t2.valor}
        setmetatable(nova_tabela, meta)
        return nova_tabela
    end,
    __mul = function(t1, t2)
        local nova_tabela = {valor = t1.valor * t2.valor}
        setmetatable(nova_tabela, meta)
        return nova_tabela
    end,
    __tostring = function(t)
        return "Tabela com valor: " .. t.valor
    end
}

-- Atribuindo a metatable à tabela
setmetatable(minha_tabela, meta)

-- Exemplo de uso
print("Exemplo de uso:")
local t1 = {valor = 5}
setmetatable(t1, meta)

local t2 = {valor = 3}
setmetatable(t2, meta)

t1:soma(10):multiplica(2):imprime()  -- Encadeamento de métodos
t2:soma(7):imprime()

local t3 = t1 + t2  -- Usando operador __add
print("t1 + t2 = " .. tostring(t3))

local t4 = t1 * t2  -- Usando operador __mul
print("t1 * t2 = " .. tostring(t4))

return minha_tabela