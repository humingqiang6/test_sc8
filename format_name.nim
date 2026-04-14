import strutils, random, times, os

# Inicializar generador de números aleatorios
randomize()

# Función para formatear nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Capitalizar primera letra de cada nombre
  let properFirst = firstName.capitalizeAscii()
  let properLast = lastName.capitalizeAscii()
  # Formatear como "Apellido, Nombre"
  result = properLast & ", " & properFirst

# Generar nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var randomStr = ""
  for i in 1..8:
    randomStr.add(chars[rand(chars.len - 1)])
  return "output_" & randomStr & ".txt"

# Datos de ejemplo
let firstName = "juan"
let lastName = "pérez"

# Formatear el nombre completo
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Escribir al archivo
try:
  var file = open(fileName, fmWrite)
  defer: file.close()
  file.writeLine("Nombre formateado: " & fullName)
  file.writeLine("Fecha: " & now().format("yyyy-MM-dd HH:mm:ss"))
  echo "Archivo creado exitosamente: " & fileName
  echo "Contenido:"
  echo "  " & fullName
except IOError as e:
  echo "Error al escribir el archivo: " & e.msg
