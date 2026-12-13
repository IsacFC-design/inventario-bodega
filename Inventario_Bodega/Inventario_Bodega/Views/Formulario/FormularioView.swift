import SwiftUI

struct FormularioView: View {
    let producto: Producto?

    @Environment(InventarioViewModel.self) private var inventario
    @Environment(\.dismiss) private var dismiss

    @State private var nombre: String
    @State private var categoria: Categoria
    @State private var precio: String
    @State private var stock: String
    @State private var mensajeError = ""
    @State private var mostrarError = false

    init(producto: Producto?) {
        self.producto = producto
        _nombre = State(initialValue: producto?.nombre ?? "")
        _categoria = State(initialValue: producto?.categoria ?? .abarrotes)
        _precio = State(initialValue: producto.map { String($0.precio) } ?? "")
        _stock = State(initialValue: producto.map { String($0.stock) } ?? "")
    }

    var body: some View {
        Form {
            Section("Datos del producto") {
                TextField("Nombre", text: $nombre)
                Picker("Categoría", selection: $categoria) {
                    ForEach(Categoria.allCases) { Text($0.nombre).tag($0) }
                }
                TextField("Precio (S/)", text: $precio)
                    .keyboardType(.decimalPad)
                TextField("Stock (unidades)", text: $stock)
                    .keyboardType(.numberPad)
            }
        }
        .navigationTitle(producto == nil ? "Nuevo producto" : "Editar producto")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            FilledPrimaryButton(texto: "Guardar producto", action: guardar)
                .padding()
                .background(.bar)
        }
        .alert("Revisa los datos", isPresented: $mostrarError) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text(mensajeError)
        }
    }

    private func guardar() {
        let nombreLimpio = nombre.trimmingCharacters(in: .whitespaces)
        guard !nombreLimpio.isEmpty else {
            return mostrar("Escribe el nombre del producto.")
        }
        guard let precioNumero = Double(precio.replacingOccurrences(of: ",", with: ".")),
              precioNumero > 0 else {
            return mostrar("El precio debe ser un número mayor que 0.")
        }
        guard let stockNumero = Int(stock), stockNumero >= 0 else {
            return mostrar("El stock debe ser un número entero, desde 0.")
        }

        var guardado = producto ?? Producto(nombre: nombreLimpio, categoria: categoria,
                                            precio: precioNumero, stock: stockNumero)
        guardado.nombre = nombreLimpio
        guardado.categoria = categoria
        guardado.precio = precioNumero
        guardado.stock = stockNumero

        inventario.guardar(guardado)
        dismiss()
    }

    private func mostrar(_ mensaje: String) {
        mensajeError = mensaje
        mostrarError = true
    }
}

#Preview {
    NavigationStack {
        FormularioView(producto: nil)
    }
    .environment(InventarioViewModel(repo: MockRepository()))
}
