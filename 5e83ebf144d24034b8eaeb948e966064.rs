// Exemplo alternativo de uso de match com enums em Rust

#[derive(Debug)]
enum StatusConexao {
    Conectado { id: u32, nome: String },
    Desconectado,
    EmConexao,
    Erro(String),
}

fn verificar_status(status: StatusConexao) {
    match status {
        StatusConexao::Conectado { id, ref nome } => {
            println!("Conectado com ID {} e nome '{}'", id, nome);
        }
        StatusConexao::Desconectado => {
            println!("Desconectado do servidor");
        }
        StatusConexao::EmConexao => {
            println!("Tentando conectar...");
        }
        StatusConexao::Erro(ref mensagem) => {
            println!("Erro de conexão: {}", mensagem);
        }
    }
}

fn main() {
    let status1 = StatusConexao::Conectado { id: 123, nome: String::from("Usuário1") };
    let status2 = StatusConexao::Desconectado;
    let status3 = StatusConexao::EmConexao;
    let status4 = StatusConexao::Erro(String::from("Falha de autenticação"));

    verificar_status(status1);
    verificar_status(status2);
    verificar_status(status3);
    verificar_status(status4);
}