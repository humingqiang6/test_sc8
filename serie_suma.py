import random

# Calcular la suma de una serie (por ejemplo, serie geométrica 1/2^n)
def calcular_suma_serie(terminos):
    suma = 0
    for i in range(terminos):
        suma += 1 / (2 ** i)
    return suma

# Número de términos a considerar
n = 10
resultado = calcular_suma_serie(n)

# Generar nombre de archivo aleatorio
nombre_archivo = f"resultado_serie_{random.randint(1000, 9999)}.txt"

# Guardar resultado en archivo
with open(nombre_archivo, 'w') as f:
    f.write(f'Suma de los primeros {n} términos de la serie: {resultado}\n')

print(f'Resultado guardado en {nombre_archivo}')