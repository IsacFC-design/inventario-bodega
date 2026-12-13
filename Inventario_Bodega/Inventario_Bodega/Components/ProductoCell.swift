import SwiftUI

struct ProductoCell: View {
    let producto: Producto

    private var stockBajo: Bool {
        producto.stock <= InventarioViewModel.umbralStockBajo
    }

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: producto.categoria.icono)
                .frame(width: 40, height: 40)
                .background(producto.categoria.color)
                .clipShape(RoundedRectangle(cornerRadius: 11))
                .foregroundStyle(Color.verdeBodega)

            VStack(alignment: .leading, spacing: 3) {
                Text(producto.nombre)
                    .font(.system(size: 15, weight: .semibold))
                Text(String(format: "S/ %.2f", producto.precio))
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(stockBajo ? "Quedan \(producto.stock)" : "\(producto.stock) und.")
                .font(.system(size: 11, weight: .bold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(stockBajo ? Color(hex: 0xFDECC8) : Color(hex: 0xE3F1EA))
                .foregroundStyle(stockBajo ? Color(hex: 0x8A5300) : Color.verdeBodega)
                .clipShape(Capsule())
        }
        .padding(12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    ProductoCell(producto: MockRepository.datosDeEjemplo[4])
        .padding()
        .background(Color.fondoBodega)
}
