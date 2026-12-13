import Foundation
import Observation

@Observable
class InventarioViewModel {

    static let umbralStockBajo = 5

    private(set) var productos: [Producto]
    private let repo: any ProductoRepository

    init(repo: any ProductoRepository) {
        self.repo = repo
        self.productos = repo.cargar()
    }
    func productos(de categoria: Categoria) -> [Producto] {
        productos.filter { $0.categoria == categoria }
    }

    func cantidad(de categoria: Categoria) -> Int {
        productos(de: categoria).count
    }

    var totalProductos: Int { productos.count }

    var productosConStockBajo: [Producto] {
        productos.filter { $0.stock <= Self.umbralStockBajo }
    }
    func guardar(_ producto: Producto) {
        if let i = productos.firstIndex(where: { $0.id == producto.id }) {
            productos[i] = producto
        } else {
            productos.append(producto)
        }
        repo.guardar(productos)
    }

    func eliminar(_ producto: Producto) {
        productos.removeAll { $0.id == producto.id }
        repo.guardar(productos)
    }
}
