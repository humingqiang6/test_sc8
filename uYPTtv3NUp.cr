# Arquivo Crystal com macros avançados para geração de métodos
# Nome aleatório gerado: uYPTtv3NUp

# Macro para criar métodos de comparação
macro define_comparisons(types)
  {% for type in types %}
    def compare_{{type.id}}(a, b)
      case "{{type}}"
      when "min"
        a < b ? a : b
      when "max"
        a > b ? a : b
      when "equal"
        a == b
      when "not_equal"
        a != b
      when "greater"
        a > b
      when "less"
        a < b
      else
        raise "Tipo de comparação desconhecida: {{type}}"
      end
    end
  {% end %}
end

# Macro para criar métodos de transformação de strings
macro define_string_transforms(transforms)
  {% for transform in transforms %}
    def {{transform.id}}_string(str)
      case "{{transform}}"
      when "upper"
        str.upcase
      when "lower"
        str.downcase
      when "reverse"
        str.reverse
      when "capitalize"
        str.capitalize
      when "titleize"
        str.split(' ').map(&.capitalize).join(' ')
      when "camelcase"
        str.split('_').map_with_index { |part, i| i == 0 ? part : part.capitalize }.join
      else
        str
      end
    end
  {% end %}
end

# Macro para criar métodos de cálculo estatístico
macro define_stats_methods(methods)
  def self.{{methods[0].id}}(arr)
    arr.sum / arr.size
  end
  
  def self.{{methods[1].id}}(arr)
    arr.min
  end
  
  def self.{{methods[2].id}}(arr)
    arr.max
  end
  
  def self.{{methods[3].id}}(arr)
    sorted = arr.sort
    size = sorted.size
    if size.odd?
      sorted[size // 2]
    else
      (sorted[size // 2 - 1] + sorted[size // 2]) // 2
    end
  end
end

module ComparisonModule
  extend self
  define_comparisons([min, max, equal, not_equal, greater, less])
end

module StringTransformModule
  extend self
  define_string_transforms([upper, lower, reverse, capitalize, titleize, camelcase])
end

module StatsModule
  extend self
  define_stats_methods([mean, minimum, maximum, median])
end

# Macro para criar métodos CRUD para entidades
macro define_crud_methods(entity)
  def create_{{entity.id}}(attributes)
    puts "Criando {{entity}} com atributos: \#{attributes}"
    # Simulação de criação
    {"id" => rand(1000), "created_at" => Time.local}.merge(attributes)
  end
  
  def read_{{entity.id}}(id)
    puts "Lendo {{entity}} com ID: \#{id}"
    # Simulação de leitura
    {"id" => id, "name" => "{{entity}}_#{id}", "updated_at" => Time.local}
  end
  
  def update_{{entity.id}}(id, attributes)
    puts "Atualizando {{entity}} com ID: \#{id}, atributos: \#{attributes}"
    # Simulação de atualização
    {"id" => id, "updated_at" => Time.local}.merge(attributes)
  end
  
  def delete_{{entity.id}}(id)
    puts "Deletando {{entity}} com ID: \#{id}"
    # Simulação de deleção
    {"id" => id, "deleted_at" => Time.local}
  end
end

class DataManager
  define_crud_methods(user)
  define_crud_methods(product)
  define_crud_methods(order)
end

# Demonstração dos métodos gerados
puts "Demonstração de macros em Crystal:"

# Testando comparações
puts "Menor entre 10 e 20: #{ComparisonModule.compare_min(10, 20)}"
puts "Maior entre 10 e 20: #{ComparisonModule.compare_max(10, 20)}"
puts "10 é igual a 20? #{ComparisonModule.compare_equal(10, 20)}"

# Testando transformações de string
text = "hello world"
puts "Original: #{text}"
puts "Maiúsculas: #{StringTransformModule.upper_string(text)}"
puts "Invertido: #{StringTransformModule.reverse_string(text)}"
puts "Capitalizado: #{StringTransformModule.capitalize_string(text)}"

# Testando métodos estatísticos
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
puts "Números: #{numbers}"
puts "Média: #{StatsModule.mean(numbers)}"
puts "Mínimo: #{StatsModule.minimum(numbers)}"
puts "Máximo: #{StatsModule.maximum(numbers)}"
puts "Mediana: #{StatsModule.median(numbers)}"

# Testando métodos CRUD
data_manager = DataManager.new
user_data = {"name" => "John Doe", "email" => "john@example.com"}
new_user = data_manager.create_user(user_data)
puts "Usuário criado: #{new_user}"

user = data_manager.read_user(123)
puts "Usuário lido: #{user}"

updated_user = data_manager.update_user(123, {"name" => "John Updated"})
puts "Usuário atualizado: #{updated_user}"

deleted = data_manager.delete_user(123)
puts "Usuário deletado: #{deleted}"