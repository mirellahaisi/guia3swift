// 1. Enums (Tipos Enumerados)

enum Resolucao {
    case sd
    case hd
    case uhd
}

enum TipoMidia {
    case musica(titulo: String, artista: String, duracao: Int)
    case video(titulo: String, duracao: Int, resolucao: Resolucao)
    case podcast(titulo: String, host: String, episodio: Int)
}

func descreverMidia(_ midia: TipoMidia) {
    switch midia {
        
    case .musica(let titulo, let artista, let duracao):
        print("Música: \(titulo)")
        print("Artista: \(artista)")
        print("Duração: \(duracao) segundos")
        
    case .video(let titulo, let duracao, let resolucao):
        var textoResolucao: String
        
        switch resolucao {
        case .sd:
            textoResolucao = "SD"
        case .hd:
            textoResolucao = "HD"
        case .uhd:
            textoResolucao = "UHD"
        }
        
        print("Vídeo: \(titulo)")
        print("Duração: \(duracao) segundos")
        print("Resolução: \(textoResolucao)")
        
    case .podcast(let titulo, let host, let episodio):
        print("Podcast: \(titulo)")
        print("Host: \(host)")
        print("Episódio: \(episodio)")
    }
}

let musica1 = TipoMidia.musica(titulo: "Shape of You", artista: "Ed Sheeran", duracao: 240)
let video1 = TipoMidia.video(titulo: "Aula de Swift", duracao: 600, resolucao: .hd)
let podcast1 = TipoMidia.podcast(titulo: "Tech Talk", host: "João", episodio: 42)

print("----- Música -----")
descreverMidia(musica1)

print("\n----- Vídeo -----")
descreverMidia(video1)

print("\n----- Podcast -----")
descreverMidia(podcast1)