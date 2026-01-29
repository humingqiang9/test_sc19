// Definindo um enum para diferentes tipos de status
enum Status {
    Ativo,
    Inativo,
    Pendente,
    Cancelado,
}

impl Status {
    // Função que usa match para lidar com diferentes valores do enum
    fn descrica_status(&self) -> String {
        match self {
            Status::Ativo => "O sistema está ativo e funcionando normalmente.".to_string(),
            Status::Inativo => "O sistema está desligado.".to_string(),
            Status::Pendente => "Ação aguardando aprovação.".to_string(),
            Status::Cancelado => "A operação foi cancelada.".to_string(),
        }
    }

    // Função que converte o status em um código numérico usando match
    fn codigo_status(&self) -> u8 {
        match self {
            Status::Ativo => 1,
            Status::Inativo => 0,
            Status::Pendente => 2,
            Status::Cancelado => 3,
        }
    }
}

fn main() {
    // Criando instâncias do enum
    let status1 = Status::Ativo;
    let status2 = Status::Inativo;
    let status3 = Status::Pendente;
    let status4 = Status::Cancelado;

    // Usando a hora atual como semente para "aleatoriedade"
    let hora = 14; // Valor fixo para demonstração (poderia ser obtido de um arquivo ou argumento)
    let minuto = 29;
    let segundo = 45;
    let numero_aleatorio = (hora * 1000) + (minuto * 10) + (segundo / 10);
    let nome_arquivo = format!("status_{}.txt", numero_aleatorio);

    // Preparando o conteúdo a ser salvo
    let mut conteudo = String::new();
    
    for status in &[status1, status2, status3, status4] {
        conteudo.push_str(&format!("Status: {:?}\n", status));
        conteudo.push_str(&format!("Descrição: {}\n", status.descrica_status()));
        conteudo.push_str(&format!("Código: {}\n", status.codigo_status()));
        conteudo.push_str("--------------------------\n");
    }

    // Tentando salvar o conteúdo em um arquivo usando match
    match std::fs::write(&nome_arquivo, conteudo) {
        Ok(_) => {
            println!("Arquivo salvo com sucesso: {}", nome_arquivo);
        }
        Err(erro) => {
            eprintln!("Erro ao salvar o arquivo: {}", erro);
        }
    }
}
