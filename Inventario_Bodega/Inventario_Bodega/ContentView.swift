import SwiftUI

struct ContentView: View {
    @State private var sesionIniciada = ProcessInfo.processInfo.arguments.contains("-demo")

    var body: some View {
        Group {
            if sesionIniciada {
                CategoriasView { sesionIniciada = false }
            } else {
                LoginView { sesionIniciada = true }
            }
        }
        .tint(Color.verdeBodega)
    }
}

#Preview {
    ContentView()
        .environment(InventarioViewModel(repo: MockRepository()))
}
