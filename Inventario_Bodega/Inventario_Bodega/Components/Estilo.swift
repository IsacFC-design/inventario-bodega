import SwiftUI

extension Color {
    init(hex: UInt) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255)
    }
    static let verdeBodega = Color(hex: 0x0F4C3A)
    static let mostazaBodega = Color(hex: 0xF2B134)
    static let fondoBodega = Color(hex: 0xF5F7F6)
}

extension View {
    func estiloCampo() -> some View {
        self
            .padding(.horizontal, 14)
            .frame(height: 52)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.black.opacity(0.1), lineWidth: 1))
    }
}

extension Categoria {
    var icono: String {
        switch self {
        case .abarrotes: return "cart.fill"
        case .bebidas:   return "waterbottle.fill"
        case .lacteos:   return "cup.and.saucer.fill"
        case .limpieza:  return "sparkles"
        case .snacks:    return "bag.fill"
        }
    }

    var color: Color {
        switch self {
        case .abarrotes: return Color(hex: 0xFDECC8)
        case .bebidas:   return Color(hex: 0xDBEAFE)
        case .lacteos:   return Color(hex: 0xEDE9FE)
        case .limpieza:  return Color(hex: 0xD1FAE5)
        case .snacks:    return Color(hex: 0xFEE2E2)
        }
    }
}
