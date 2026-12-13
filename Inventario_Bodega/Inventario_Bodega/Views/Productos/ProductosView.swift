import SwiftUI

struct ProductosView: View {
    let categoria: Categoria
    @Environment(InventarioViewModel.self) private var inventario

    var body: some View {
        let items = inventario.productos(de: categoria)

        Group {
            if items.isEmpty {
                ContentUnavailableView("Sin productos",
                                       systemImage: "shippingbox",
                                       description: Text("Agrega el primero con el botón +."))
            } else {
                List {
                    ForEach(items) { producto in
                        NavigationLink(value: Ruta.formulario(producto)) {
                            ProductoCell(producto: producto)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .swipeActions {
                            Button("Eliminar", role: .destructive) {
                                inventario.eliminar(producto)
                            }
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .background(Color.fondoBodega)
        .navigationTitle(categoria.nombre)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: Ruta.formulario(nil)) {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ProductosView(categoria: .bebidas)
    }
    .environment(InventarioViewModel(repo: MockRepository()))
}
