import strutils, random, os

# Genera un nombre de archivo aleatorio
proc generarNombreAleatorio(): string =
  let letras = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var resultado = ""
  for i in 1..8:
    let indice = rand(letras.len - 1)
    resultado.add(letras[indice])
  return resultado & ".txt"

# Formatea el nombre completo
proc formatearNombreCompleto(nombre: string, apellidoPaterno: string, apellidoMaterno: string): string =
  # Capitaliza cada palabra (primera letra mayúscula, resto minúscula)
  var formatoNombre = nombre.capitalizeAscii
  var formatoApellidoPaterno = apellidoPaterno.capitalizeAscii
  var formatoApellidoMaterno = apellidoMaterno.capitalizeAscii
  
  # Combina en formato: "Nombre ApellidoPaterno ApellidoMaterno"
  result = format("{} {} {}", formatoNombre, formatoApellidoPaterno, formatoApellidoMaterno)

# Programa principal
when isMainModule:
  echo "=== Formateador de Nombres Completos ==="
  
  # Solicita datos al usuario
  echo "\nIngresa tu nombre:"
  let nombre = readLine(stdin)
  
  echo "Ingresa tu apellido paterno:"
  let apellidoPaterno = readLine(stdin)
  
  echo "Ingresa tu apellido materno:"
  let apellidoMaterno = readLine(stdin)
  
  # Formatea el nombre completo
  let nombreFormateado = formatearNombreCompleto(nombre, apellidoPaterno, apellidoMaterno)
  
  echo "\nNombre formateado:"
  echo $nombreFormateado
  
  # Genera nombre de archivo aleatorio
  let nombreArchivo = generarNombreAleatorio()
  
  # Guarda en archivo
  try:
    writeFile(nombreArchivo, nombreFormateado)
    echo "\n✓ Nombre guardado exitosamente en: $1" % [nombreArchivo]
    
    # Verifica que se haya creado el archivo
    if fileExists(nombreArchivo):
      echo "✓ Archivo verificado correctamente."
      
      # Lee y muestra el contenido del archivo como demostración
      let contenido = readFile(nombreArchivo)
      echo "\nContenido del archivo '$1':" % [nombreArchivo]
      echo contenido
    else:
      echo "✗ Error: El archivo no fue creado."
    
  except OSError as e:
    echo "✗ Error al escribir en archivo: $1" % [e.msg]
