import Foundation

struct Producto: Identifiable, Codable, Hashable {
    var id = UUID()
    var nombre: String
    var categoria: Categoria
    var precio: Double
    var stock: Int
}
