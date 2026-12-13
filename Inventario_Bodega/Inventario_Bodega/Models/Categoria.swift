import Foundation

enum Categoria: String, Codable, CaseIterable, Identifiable {
    case abarrotes, bebidas, lacteos, limpieza, snacks

    var id: Self { self }

    var nombre: String {
        switch self {
        case .abarrotes: return "Abarrotes"
        case .bebidas:   return "Bebidas"
        case .lacteos:   return "Lácteos"
        case .limpieza:  return "Limpieza"
        case .snacks:    return "Snacks"
        }
    }
}
