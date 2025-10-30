// Exemplo de uso de match em Rust para lidar com diferentes valores de enum

// Definindo um enum para representar diferentes tipos de mensagem
#[derive(Debug)]
enum Mensagem {
    Sair,
    Mover { x: i32, y: i32 },
    Escrever(String),
    AlterarCor(i32, i32, i32),
}

// Função que usa match para tratar diferentes valores do enum
fn processar_mensagem(msg: Mensagem) {
    match msg {
        Mensagem::Sair => {
            println!("Encerrando o programa...");
        }
        Mensagem::Mover { x, y } => {
            println!("Movendo para a posição x: {}, y: {}", x, y);
        }
        Mensagem::Escrever(texto) => {
            println!("Escrevendo texto: '{}'", texto);
        }
        Mensagem::AlterarCor(r, g, b) => {
            println!("Alterando cor para RGB({}, {}, {})", r, g, b);
        }
    }
}

fn main() {
    // Exemplos de uso do enum com diferentes valores
    let mensagem1 = Mensagem::Sair;
    let mensagem2 = Mensagem::Mover { x: 10, y: 20 };
    let mensagem3 = Mensagem::Escrever(String::from("Olá, Rust!"));
    let mensagem4 = Mensagem::AlterarCor(255, 128, 0);

    processar_mensagem(mensagem1);
    processar_mensagem(mensagem2);
    processar_mensagem(mensagem3);
    processar_mensagem(mensagem4);
}