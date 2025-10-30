# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  if (!is.numeric(datos)) {
    stop("El vector debe contener solo valores numéricos.")
  }
  
  n <- length(datos)
  if (n < 2) {
    stop("Se requieren al menos 2 observaciones para calcular la desviación estándar.")
  }
  
  media <- mean(datos)
  varianza <- sum((datos - media)^2) / (n - 1)
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso:
# datos_ejemplo <- c(10, 12, 23, 23, 16, 23, 21, 16)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(paste("Desviación estándar:", resultado))