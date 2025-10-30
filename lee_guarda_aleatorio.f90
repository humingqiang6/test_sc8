program lee_guarda_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, n_datos, io_status
    character(len=20) :: entrada_nombre = "datos_entrada.txt"
    character(len=50) :: salida_nombre
    integer :: random_num
    
    ! Abrir y leer el archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede abrir el archivo de entrada: ', entrada_nombre
        stop
    end if
    
    ! Contar el número de datos
    n_datos = 0
    do
        read(10, *, iostat=io_status)
        if (io_status /= 0) exit
        n_datos = n_datos + 1
        if (n_datos >= max_datos) exit
    end do
    
    ! Volver al inicio del archivo
    rewind(10)
    
    ! Leer los datos
    do i = 1, n_datos
        read(10, *) datos(i)
    end do
    
    close(10)
    
    ! Generar un número aleatorio para el nombre del archivo
    call random_seed()
    call system_clock(count=random_num)
    
    ! Crear nombre aleatorio para el archivo de salida
    write(salida_nombre, '(A,I0,A)') 'datos_salida_', abs(random_num), '.txt'
    
    ! Abrir archivo de salida con nombre aleatorio
    open(unit=20, file=salida_nombre, status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede crear el archivo de salida: ', salida_nombre
        stop
    end if
    
    ! Escribir los datos en el archivo de salida
    do i = 1, n_datos
        write(20, *) datos(i)
    end do
    
    close(20)
    
    print *, 'Datos leídos del archivo: ', entrada_nombre
    print *, 'Datos escritos en el archivo: ', salida_nombre
    print *, 'Número de datos procesados: ', n_datos
    
end program lee_guarda_aleatorio