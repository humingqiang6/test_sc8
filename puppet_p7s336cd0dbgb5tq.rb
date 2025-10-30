class Puppet
  def initialize
    @users = {}
  end

  # Método para crear un nuevo usuario
  def create_user(username, password = nil, options = {})
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    user_data = {
      username: username,
      password: password,
      home_dir: options[:home_dir] || "/home/#{username}",
      shell: options[:shell] || "/bin/bash",
      groups: options[:groups] || []
    }

    @users[username] = user_data
    puts "Usuario #{username} creado exitosamente."
    true
  end

  # Método para eliminar un usuario
  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Método para listar todos los usuarios
  def list_users
    puts "Usuarios del sistema:"
    @users.each do |username, data|
      puts "- #{username} (Home: #{data[:home_dir]}, Shell: #{data[:shell]})"
    end
  end

  # Método para verificar si un usuario existe
  def user_exists?(username)
    @users.key?(username)
  end

  # Método para cambiar la contraseña de un usuario
  def change_password(username, new_password)
    if @users.key?(username)
      @users[username][:password] = new_password
      puts "Contraseña actualizada para el usuario #{username}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Método para añadir un usuario a un grupo
  def add_user_to_group(username, group)
    if @users.key?(username)
      unless @users[username][:groups].include?(group)
        @users[username][:groups] << group
        puts "Usuario #{username} añadido al grupo #{group}."
      else
        puts "El usuario #{username} ya pertenece al grupo #{group}."
      end
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("juan", "password123", home_dir: "/home/juan", shell: "/bin/bash", groups: ["users"])
  puppet.create_user("ana", "password456", home_dir: "/home/ana", shell: "/bin/zsh")
  
  # Listar usuarios
  puppet.list_users
  
  # Añadir usuario a un grupo
  puppet.add_user_to_group("juan", "sudo")
  
  # Cambiar contraseña
  puppet.change_password("ana", "nuevacontraseña")
  
  # Verificar si un usuario existe
  puts "¿Existe el usuario juan? #{puppet.user_exists?('juan')}"
  
  # Eliminar un usuario
  puppet.delete_user("ana")
  
  # Listar usuarios nuevamente
  puppet.list_users
end