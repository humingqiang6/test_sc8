/**
 * Filters a list of strings based on a given predicate.
 * 
 * @param strings The list of strings to filter
 * @param predicate The condition to apply for filtering
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

// Example usage:
fun main() {
    val originalList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filteredByLength = filterStrings(originalList) { it.length > 5 }
    println("Strings with length > 5: $filteredByLength")
    
    // Filter strings that start with 'a' or 'b'
    val filteredByStart = filterStrings(originalList) { it.startsWith('a') || it.startsWith('b') }
    println("Strings starting with 'a' or 'b': $filteredByStart")
    
    // Filter strings containing 'e'
    val filteredByChar = filterStrings(originalList) { it.contains('e') }
    println("Strings containing 'e': $filteredByChar")
}