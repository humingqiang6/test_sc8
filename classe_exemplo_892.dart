class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor nomeado
  Pessoa.nomeado(this.nome, this.idade, {this.cidade = 'Desconhecida'});

  // Método para exibir informações
  void mostrarInfo() {
    print('Nome: $nome, Idade: $idade, Cidade: $cidade');
  }
}

void main() {
  // Exemplo de uso do construtor nomeado
  var pessoa1 = Pessoa.nomeado('João', 30);
  var pessoa2 = Pessoa.nomeado('Maria', 25, cidade: 'São Paulo');
  
  pessoa1.mostrarInfo();
  pessoa2.mostrarInfo();
}