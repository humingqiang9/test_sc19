/**
 * Classe selada que representa diferentes estados em um aplicativo
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val content: String) : State()
}

// Exemplo de uso
fun main() {
    val states = listOf(
        State.Loading,
        State.Success,
        State.Error,
        State.Data("Exemplo de conteúdo")
    )
    
    states.forEach { state ->
        when (state) {
            is State.Loading -> println("Estado: Carregando...")
            is State.Success -> println("Estado: Sucesso!")
            is State.Error -> println("Estado: Erro ocorreu")
            is State.Data -> println("Estado: Dados - ${state.content}")
        }
    }
}