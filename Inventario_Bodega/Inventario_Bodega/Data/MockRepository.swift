import Foundation

struct MockRepository: ProductoRepository {

    static let datosDeEjemplo: [Producto] = [
        Producto(nombre: "Arroz 1 kg", categoria: .abarrotes, precio: 4.80, stock: 30),
        Producto(nombre: "Aceite 1 L", categoria: .abarrotes, precio: 9.50, stock: 4),
        Producto(nombre: "Agua 625 ml", categoria: .bebidas, precio: 1.50, stock: 24),
        Producto(nombre: "Gaseosa 1.5 L", categoria: .bebidas, precio: 6.50, stock: 12),
        Producto(nombre: "Jugo 1 L", categoria: .bebidas, precio: 4.80, stock: 2),
        Producto(nombre: "Leche 1 L", categoria: .lacteos, precio: 4.90, stock: 18),
        Producto(nombre: "Yogurt 1 L", categoria: .lacteos, precio: 7.20, stock: 9),
        Producto(nombre: "Detergente 800 g", categoria: .limpieza, precio: 12.00, stock: 15),
        Producto(nombre: "Papas fritas", categoria: .snacks, precio: 2.50, stock: 40)
    ]

    func cargar() -> [Producto] { Self.datosDeEjemplo }

    func guardar(_ productos: [Producto]) { }
}
