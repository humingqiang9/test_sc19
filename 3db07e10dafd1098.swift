import Foundation

enum Mensagem {
    case texto(String)
    case imagem(url: String, tamanho: Int)
    case audio(duracao: TimeInterval)
    case video(url: String, duracao: TimeInterval, thumbnail: String?)
}

// Exemplo de uso:
let msg1 = Mensagem.texto("Olá, mundo!")
let msg2 = Mensagem.imagem(url: "https://exemplo.com/foto.jpg", tamanho: 1024)
let msg3 = Mensagem.audio(duracao: 30.5)
let msg4 = Mensagem.video(url: "https://exemplo.com/video.mp4", duracao: 120.0, thumbnail: "thumb.jpg")

func processarMensagem(_ mensagem: Mensagem) {
    switch mensagem {
    case .texto(let conteudo):
        print("Texto: \(conteudo)")
    case .imagem(let url, let tamanho):
        print("Imagem: \(url) (\(tamanho) bytes)")
    case .audio(let duracao):
        print("Áudio: \(duracao) segundos")
    case .video(let url, let duracao, let thumbnail):
        print("Vídeo: \(url) (\(duracao)s) - Thumbnail: \(thumbnail ?? "não disponível")")
    }
}

processarMensagem(msg1)
processarMensagem(msg2)
processarMensagem(msg3)
processarMensagem(msg4)

