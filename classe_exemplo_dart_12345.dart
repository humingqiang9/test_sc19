class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor nomeado
  Pessoa.nomeado(this.nome, this.idade, {this.email});

  // Método para exibir informações
  void exibirInformacoes() {
    print('Nome: $nome');
    print('Idade: $idade');
    print('Email: ${email ?? "Não informado"}');
  }
}

// Exemplo de uso
void main() {
  var pessoa1 = Pessoa.nomeado('João Silva', 30);
  var pessoa2 = Pessoa.nomeado('Maria Oliveira', 25, email: 'maria@example.com');

  pessoa1.exibirInformacoes();
  print('---');
  pessoa2.exibirInformacoes();
}