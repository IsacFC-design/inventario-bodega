import Foundation

enum Ruta: Hashable {
    case productos(Categoria)
    case formulario(Producto?)
}
