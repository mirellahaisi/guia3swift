// 2. Closures (Funções Anônimas)

func filtrarArray(_ numeros: [Int], usando criterio: (Int) -> Bool) -> [Int] {
    var resultado: [Int] = []
    
    for numero in numeros {
        if criterio(numero) {
            resultado.append(numero)
        }
    }
    
    return resultado
}

class Filtro {
    var limite = 5
    
    lazy var aplicarFiltro: ([Int]) -> [Int] = { [weak self] numeros in
        guard let self = self else { return [] }
        return filtrarArray(numeros) { $0 > self.limite }
    }
}

let numeros = [1,2,3,4,5,6,7,8,9,10]

let filtro = Filtro()
let resultado = filtro.aplicarFiltro(numeros)

print("Resultado: \(resultado)")