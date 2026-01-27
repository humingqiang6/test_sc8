class Pessoa {
  String nome;
  int idade;

  // Construtor nomeado
  Pessoa.comNomeEIdade(this.nome, this.idade);

  // Construtor padrão
  Pessoa.defaultConstructor();

  void exibirInformacoes() {
    print('Nome: $nome, Idade: $idade');
  }
}

void main() {
  // Usando construtor nomeado
  var pessoa1 = Pessoa.comNomeEIdade('João', 30);
  pessoa1.exibirInformacoes();

  // Usando construtor padrão
  var pessoa2 = Pessoa.defaultConstructor();
  pessoa2.nome = 'Maria';
  pessoa2.idade = 25;
  pessoa2.exibirInformacoes();
}