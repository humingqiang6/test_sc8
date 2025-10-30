class Pessoa {
  String nome;
  int idade;
  String? cidade; // campo opcional

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.cidade});

  // Construtor nomeado
  Pessoa.adulto(this.nome) : idade = 18, cidade = 'Desconhecida';

  // Outro construtor nomeado
  Pessoa.crianca(this.nome) : idade = 10, cidade = 'Desconhecida';

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, cidade: $cidade)';
  }
}

void main() {
  // Usando o construtor nomeado
  var adulto = Pessoa.adulto('João');
  var crianca = Pessoa.crianca('Maria');
  var pessoaNormal = Pessoa('Carlos', 25, cidade: 'São Paulo');

  print(adulto);
  print(crianca);
  print(pessoaNormal);
}