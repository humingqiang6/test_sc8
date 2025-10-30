# Template for generating repetitive code in Nim
# This template demonstrates how to create generic code patterns

import std/strutils
import std/random

# Generic template for creating repetitive functions
template generateFunctions(namePrefix: string, count: int, body: untyped) =
  ## Generates 'count' number of functions with names starting with 'namePrefix'
  var i = 0
  while i < count:
    let funcName = ident(namePrefix & $i)
    quote do:
      proc `funcName`() =
        `body`
    inc(i)

# Example usage of the template
generateFunctions("myFunc", 5):
  echo "This is function number: ", getCurrentExceptionMsg()

# Template for creating repetitive data structures
template createMultipleVars(typeName: typedesc, varPrefix: string, count: int) =
  ## Creates 'count' number of variables of type 'typeName' with names starting with 'varPrefix'
  var i = 0
  while i < count:
    let varName = ident(varPrefix & $i)
    quote do:
      var `varName`: `typeName` = `typeName`() # Initialize with default value
    inc(i)

# Example usage
createMultipleVars(int, "counter", 3)
createMultipleVars(string, "text", 2)

# Template for creating repetitive conditional statements
template repeatIf(condition: untyped, count: int, action: untyped) =
  ## Repeats an action 'count' times if condition is true
  var i = 0
  while i < count:
    if `condition`:
      `action`
    inc(i)

# Example usage
var shouldRun = true
repeatIf(shouldRun, 3):
  echo "Running action ", i

# Template for creating repetitive loops with different parameters
template forEachRange(start, end, step: int, body: untyped) =
  ## Executes body for each step in the range
  var current = start
  while current <= end:
    let it = current
    `body`
    current += step

# Example usage
forEachRange(0, 10, 2):
  echo "Current value: ", it