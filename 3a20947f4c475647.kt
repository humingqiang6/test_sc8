/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class ComDado(val dado: String) : Estado()
}

// Exemplo de uso
fun main() {
    val estados: List<Estado> = listOf(
        Estado.Carregando,
        Estado.Sucesso,
        Estado.Erro,
        Estado.ComDado("Exemplo de dado")
    )
    
    estados.forEach { estado ->
        when (estado) {
            is Estado.Carregando -> println("Estado: Carregando")
            is Estado.Sucesso -> println("Estado: Sucesso")
            is Estado.Erro -> println("Estado: Erro")
            is Estado.ComDado -> println("Estado: Com Dado - ${estado.dado}")
        }
    }
}