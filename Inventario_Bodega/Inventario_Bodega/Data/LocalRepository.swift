import Foundation

struct LocalRepository: ProductoRepository {

    private let clave = "productos"

    func cargar() -> [Producto] {
        guard let data = UserDefaults.standard.data(forKey: clave) else {
            return MockRepository.datosDeEjemplo
        }
        return (try? JSONDecoder().decode([Producto].self, from: data)) ?? []
    }

    func guardar(_ productos: [Producto]) {
        guard let data = try? JSONEncoder().encode(productos) else { return }
        UserDefaults.standard.set(data, forKey: clave)
    }
}
