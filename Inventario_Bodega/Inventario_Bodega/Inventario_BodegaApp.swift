import SwiftUI

@main
struct Inventario_BodegaApp: App {

    @State private var inventario = InventarioViewModel(repo: LocalRepository())

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(inventario)
        }
    }
}
