// 4. Generics 

struct ResultadoOperacao<T, E> {
    var sucesso: T?
    var erro: E?
    
    init(sucesso: T) {
        self.sucesso = sucesso
        self.erro = nil
    }
    
    init(erro: E) {
        self.sucesso = nil
        self.erro = erro
    }
}

func converterParaInteiro(_ valores: [String]) -> [ResultadoOperacao<Int, String>] {
    var resultados: [ResultadoOperacao<Int, String>] = []
    
    for valor in valores {
        if let numero = Int(valor) {
            let resultado = ResultadoOperacao<Int, String>(sucesso: numero)
            resultados.append(resultado)
        } else {
            let resultado = ResultadoOperacao<Int, String>(erro: "\"\(valor)\" não é um inteiro válido")
            resultados.append(resultado)
        }
    }
    
    return resultados
}


let entradas = ["10", "25", "abc", "42", "7x", "100"]

let resultados = converterParaInteiro(entradas)

for resultado in resultados {
    if let valor = resultado.sucesso {
        print("Sucesso: \(valor)")
    } else if let mensagemErro = resultado.erro {
        print("Erro: \(mensagemErro)")
    }
}