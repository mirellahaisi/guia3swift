// 5. Protocolos (Avançado)

protocol Desenhavel {
    var area: Double { get }
    func desenhar()
}

struct Circulo: Desenhavel {
    var raio: Double
    
    var area: Double {
        return Double.pi * raio * raio
    }
    
    func desenhar() {
        print("Desenhando um círculo")
    }
}

struct Retangulo: Desenhavel {
    var largura: Double
    var altura: Double
    
    var area: Double {
        return largura * altura
    }
    
    func desenhar() {
        print("Desenhando um retângulo")
    }
}

extension Desenhavel {
    func imprimirDescricao() {
        print("Tipo: \(type(of: self)) | Área: \(area)")
    }
}

func desenharFormas(_ formas: [Desenhavel]) {
    for forma in formas {
        forma.desenhar()
    }
}


let circulo = Circulo(raio: 3.0)
let retangulo = Retangulo(largura: 4.0, altura: 5.0)

circulo.imprimirDescricao()
circulo.desenhar()

retangulo.imprimirDescricao()
retangulo.desenhar()

let formas: [Desenhavel] = [circulo, retangulo]

print("\nDesenhando todas as formas:")
desenharFormas(formas)