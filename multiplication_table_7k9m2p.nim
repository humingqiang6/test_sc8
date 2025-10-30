proc multiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      stdout.write align((i * j), 4)
    echo()

multiplicationTable()