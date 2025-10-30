/**
 * Функция, которая фильтрует список строк по заданному критерию.
 * В данном случае фильтруем строки, которые начинаются с заглавной буквы.
 */
fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.isNotEmpty() && it[0].isUpperCase() }
}

// Пример использования
fun main() {
    val strings = listOf("Apple", "banana", "Cherry", "date", "Elderberry", "fig")
    val filteredStrings = filterStrings(strings)
    println("Отфильтрованные строки: $filteredStrings")
}