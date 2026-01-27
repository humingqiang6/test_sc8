proc printMultiplicationTable() =
  echo "Таблица умножения:"
  echo "------------------"
  
  for i in 1..10:
    for j in 1..10:
      stdout.write $i & " x " & $j & " = " & $(i * j)
      if j < 10:
        stdout.write " | "
    echo ""

printMultiplicationTable()