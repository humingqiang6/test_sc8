# Programa Fortran: Lee y Guarda con Nombre Aleatorio

Este programa en Fortran realiza las siguientes operaciones:

1. Lee datos de un archivo de entrada (`datos_entrada.txt`)
2. Genera un nombre aleatorio para el archivo de salida basado en el reloj del sistema
3. Guarda los datos leídos en un nuevo archivo con el nombre generado aleatoriamente

## Archivos generados:
- `datos_entrada.txt`: Archivo de ejemplo con datos de entrada
- `lee_guarda_aleatorio.f90`: Código fuente del programa
- `lee_guarda_aleatorio`: Ejecutable generado
- `datos_salida_XXXXXX.txt`: Archivo de salida con nombre aleatorio generado

## Compilación y ejecución:
```bash
gfortran -o lee_guarda_aleatorio lee_guarda_aleatorio.f90
./lee_guarda_aleatorio
```

## Funcionamiento:
- El programa abre y lee todos los números enteros del archivo de entrada
- Cuenta cuántos datos hay y los almacena en un array
- Genera un nombre de archivo aleatorio basado en el valor del reloj del sistema
- Escribe los mismos datos en el archivo de salida con nombre aleatorio