import SwiftUI

struct CategoriasView: View {
    @Environment(InventarioViewModel.self) private var inventario
    var cerrarSesion: () -> Void

    @State private var path: [Ruta] = {
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-formulario") { return [.productos(.bebidas), .formulario(nil)] }
        if args.contains("-productos") { return [.productos(.bebidas)] }
        return []
    }()
    
    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(spacing: 12) {
                    HStack(spacing: 12) {
                        tarjeta(valor: inventario.totalProductos, titulo: "Productos", color: .primary)
                        tarjeta(valor: inventario.productosConStockBajo.count,
                                titulo: "Con stock bajo", color: Color(hex: 0xB26A00))
                    }

                    ForEach(Categoria.allCases) { categoria in
                        NavigationLink(value: Ruta.productos(categoria)) {
                            filaCategoria(categoria)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .background(Color.fondoBodega)
            .navigationTitle("Inventario")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Salir", action: cerrarSesion)
                }
            }
            .navigationDestination(for: Ruta.self) { ruta in
                switch ruta {
                case .productos(let categoria):
                    ProductosView(categoria: categoria)
                case .formulario(let producto):
                    FormularioView(producto: producto)
                }
            }
        }
    }

    private func tarjeta(valor: Int, titulo: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("\(valor)")
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(color)
            Text(titulo)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private func filaCategoria(_ categoria: Categoria) -> some View {
        HStack(spacing: 12) {
            Image(systemName: categoria.icono)
                .frame(width: 40, height: 40)
                .background(categoria.color)
                .clipShape(RoundedRectangle(cornerRadius: 11))
                .foregroundStyle(Color.verdeBodega)
            Text(categoria.nombre)
                .font(.system(size: 16, weight: .semibold))
            Spacer()
            Text("\(inventario.cantidad(de: categoria))")
                .font(.system(size: 12, weight: .bold))
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .background(Color(hex: 0xE3F1EA))
                .foregroundStyle(Color.verdeBodega)
                .clipShape(Capsule())
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    CategoriasView { }
        .environment(InventarioViewModel(repo: MockRepository()))
}
