# Процедура для вывода таблицы умножения
proc multiplicationTable() =
  echo "Таблица умножения:"
  echo ""
  
  # Выводим заголовок
  stdout.write "   |"
  for i in 1..10:
    stdout.write align($i, 4)
  echo ""
  echo "----" & repeat("-", 10*4)
  
  # Выводим строки таблицы
  for i in 1..10:
    stdout.write align($i, 3) & "|"
    for j in 1..10:
      stdout.write align($(i*j), 4)
    echo ""

# Вызов процедуры
multiplicationTable()