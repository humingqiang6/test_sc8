# Arquivo Crystal com macro para gerar métodos
# Nome aleatório gerado: wSFLGoGkTQSj

# Macro para criar métodos de operações matemáticas
macro define_math_operations(operations)
  {% for op in operations %}
    def {{op.id}}(a, b)
      case "{{op}}"
      when "add"
        a + b
      when "subtract" 
        a - b
      when "multiply"
        a * b
      when "divide"
        b != 0 ? a / b : raise "Divisão por zero!"
      when "power"
        a ** b
      else
        raise "Operação desconhecida: {{op}}"
      end
    end
  {% end %}
end

# Macro para criar métodos getter e setter para propriedades
macro define_properties(props)
  {% for prop in props %}
    def {{prop.id}}
      @{{prop.id}}
    end
    
    def {{prop.id}}=(value)
      @{{prop.id}} = value
    end
    
    def has_{{prop.id}}?
      !@{{prop.id}}.nil?
    end
  {% end %}
end

# Usando os macros
class Calculator
  define_math_operations([add, subtract, multiply, divide, power])
end

class Person
  # Inicializando variáveis de instância
  def initialize
    @name = nil
    @age = nil
    @email = nil
  end
  
  define_properties([name, age, email])
  
  def to_s
    "Person(name: #{@name}, age: #{@age}, email: #{@email})"
  end
end

# Macro para criar métodos de validação
macro define_validations(validations)
  def validate!
    errors = [] of String
    
    {% for validation in validations %}
      {% if validation[0] == :presence %}
        if @{{validation[1].id}}.nil? || @{{validation[1].id}}.is_a?(String) && @{{validation[1].id}}.empty?
          errors << "{{validation[1]}} não pode estar vazio"
        end
      {% elsif validation[0] == :type %}
        # Validação de tipo seria mais complexa em Crystal, simplificando para este exemplo
      {% end %}
    {% end %}
    
    unless errors.empty?
      raise "Erros de validação: \#{errors.join(', ')}"
    end
  end
end

# Exemplo de uso
puts "Testando métodos gerados por macros:"

calc = Calculator.new
puts "5 + 3 = #{calc.add(5, 3)}"
puts "10 - 4 = #{calc.subtract(10, 4)}"
puts "6 * 7 = #{calc.multiply(6, 7)}"
puts "8 / 2 = #{calc.divide(8, 2)}"

person = Person.new
person.name = "João"
person.age = 25
person.email = "joao@example.com"

puts person.to_s
puts "Tem nome? #{person.has_name?}"

# Testando validação (comentado para não causar erro)
# person.validate!