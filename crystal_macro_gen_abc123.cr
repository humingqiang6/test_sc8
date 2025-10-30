# Macro em Crystal para gerar métodos dinamicamente
# Este macro gera métodos baseados em uma lista de nomes fornecida

macro define_methods(names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name}} foi chamado!"
    end
    
    def {{name.id}}_with_return
      "Retorno do método {{name}}"
    end
  {% end %} 
end

# Usando um módulo para demonstrar o macro
module ExampleModule
  # Chamando o macro com uma lista de nomes de métodos
  define_methods([foo, bar, baz, hello, world, crystal])
  
  # Macro para criar métodos com parâmetros
  macro define_param_methods(methods)
    {% for method in methods %}
      def {{method.id}}(value)
        puts "Método {{method}} chamado com valor: \#{value}"
        value * 2
      end
    {% end %}
  end
  
  define_param_methods([multiply, double, scale])
end

# Classe para testar os métodos gerados
class TestClass
  include ExampleModule
  
  # Macro para criar métodos de atribuição
  macro define_accessors(properties)
    {% for prop in properties %}
      def {{prop.id}}
        @{{prop.id}}
      end
      
      def {{prop.id}}=(value)
        @{{prop.id}} = value
      end
    {% end %}
  end
  
  define_accessors([name, age, email])
end

# Exemplo de uso dos métodos gerados
puts "Testando os métodos gerados:"
obj = TestClass.new

# Testando métodos simples
obj.foo
obj.bar
obj.world

# Testando métodos com parâmetros
result = obj.multiply(5)
puts "Resultado: #{result}"

# Testando métodos de acesso
obj.name = "Crystal Macro"
obj.age = 30
puts "Nome: #{obj.name}, Idade: #{obj.age}"