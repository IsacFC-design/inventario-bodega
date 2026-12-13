import Foundation

protocol ProductoRepository {
    func cargar() -> [Producto]
    func guardar(_ productos: [Producto])
}
