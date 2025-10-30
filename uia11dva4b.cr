# Macro Crystal para gerar métodos dinamicamente
module MethodGenerator
  # Macro que gera métodos baseados em um array de nomes
  macro define_methods(method_names)
    {% for name in method_names %}
      def {{name.id}};
        puts "Método {{name}} foi chamado!"
      end
    {% end %}

    # Gera métodos com parâmetros
    {% for name in method_names %}
      def {{name.id}}_with_args(arg);
        puts "Método {{name}} foi chamado com argumento: \#{arg}"
      end
    {% end %}
  end
end

# Exemplo de uso do macro
class ExampleClass
  extend MethodGenerator
  define_methods [:hello, :world, :crystal, :macro]
end

# Testando os métodos gerados
example = ExampleClass.new
example.hello
example.world
example.crystal
example.macro
example.hello_with_args("teste")
example.world_with_args(42)