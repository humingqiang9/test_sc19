class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor padrão
  Pessoa(this.nome, this.idade, [this.cidade]);

  // Construtor nomeado
  Pessoa.comCidade(this.nome, this.idade, this.cidade);

  // Construtor nomeado com inicialização personalizada
  Pessoa.anonima()
      : nome = 'Anônimo',
        idade = 0,
        cidade = 'Desconhecida';

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, cidade: $cidade)';
  }
}

void main() {
  // Exemplos de uso dos construtores
  var pessoa1 = Pessoa('João', 30);
  var pessoa2 = Pessoa.comCidade('Maria', 25, 'São Paulo');
  var pessoa3 = Pessoa.anonima();

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}