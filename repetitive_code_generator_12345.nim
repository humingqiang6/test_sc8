# Template for generating repetitive code in Nim
# This template demonstrates how to create generic code that can be reused

import macros

# Template for creating multiple similar functions
template createMultipleFuncs(funcName: untyped, count: static[int], body: untyped) =
  # Creates multiple functions with similar structure
  # Each function is named funcName followed by a number
  when count > 0:
    proc funcName & "0"() = 
      body
    
    # Create additional functions based on count
    for i in 1 ..< count:
      block:
        proc funcName & $i() = 
          body

# Template for creating repetitive variable declarations
template repeatVarDecl(varName: untyped, count: static[int], varType: typed) =
  # Creates multiple variables with similar names
  for i in 0 ..< count:
    block:
      var varName & $i: varType

# Template for creating repetitive if-else chains
template createIfChain(conditionList: untyped, actionList: untyped) =
  # Creates an if-elif chain from lists of conditions and actions
  var first = true
  for i in 0 ..< len(conditionList):
    if first:
      if conditionList[i]:
        actionList[i]()
      first = false
    else:
      elif conditionList[i]:
        actionList[i]()

# Template for creating repetitive loops
template repeatBlock(count: static[int], body: untyped) =
  # Repeats a code block a specified number of times
  for i in 0 ..< count:
    body

# Example usage of the templates
when isMainModule:
  # Example 1: Create multiple similar functions
  createMultipleFuncs(myFunc, 3):
    echo "Hello from function!"
  
  # Example 2: Create multiple variables
  repeatVarDecl(myVar, 5, int)
  
  # Example 3: Repeat a block of code
  echo "Repeating a block 3 times:"
  repeatBlock(3):
    echo "Iteration"
  
  # Test the generated functions
  myFunc0()
  myFunc1()
  myFunc2()
  
  # Set and print the generated variables
  myVar0 = 10
  myVar1 = 20
  myVar2 = 30
  echo "Generated variables: ", myVar0, ", ", myVar1, ", ", myVar2