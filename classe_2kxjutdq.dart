class Pessoa {
  String nome;
  int idade;
  String? cidade; // campo opcional

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.cidade});

  // Construtor nomeado alternativo
  Pessoa.nomeado({required this.nome, required this.idade, this.cidade = 'Desconhecida'});

  // Método para exibir informações
  void exibirInformacoes() {
    print('Nome: $nome, Idade: $idade, Cidade: $cidade');
  }
}

// Exemplo de uso da classe
void main() {
  // Usando o construtor nomeado padrão
  var pessoa1 = Pessoa(nome: 'João', idade: 30, cidade: 'São Paulo');
  
  // Usando o construtor nomeado alternativo
  var pessoa2 = Pessoa.nomeado(nome: 'Maria', idade: 25);
  
  pessoa1.exibirInformacoes();
  pessoa2.exibirInformacoes();
}