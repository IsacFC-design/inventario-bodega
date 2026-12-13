import SwiftUI

struct LoginView: View {
    var alIniciarSesion: () -> Void

    @State private var dni = ""
    @State private var password = ""
    @State private var mensajeError = ""
    @State private var mostrarError = false

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                Text("MB")
                    .font(.system(size: 32, weight: .heavy))
                    .foregroundStyle(Color.verdeBodega)
                    .frame(width: 76, height: 76)
                    .background(Color.mostazaBodega)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                Text("Mi Bodega")
                    .font(.largeTitle.bold())
                Text("Tu inventario, siempre al día")
                    .font(.subheadline)
                    .opacity(0.8)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 40)
            .background {
                UnevenRoundedRectangle(bottomLeadingRadius: 32, bottomTrailingRadius: 32)
                    .fill(Color.verdeBodega)
                    .ignoresSafeArea(edges: .top)
            }

            VStack(spacing: 14) {
                TextField("DNI (8 dígitos)", text: $dni)
                    .keyboardType(.numberPad)
                    .estiloCampo()
                SecureField("Contraseña", text: $password)
                    .estiloCampo()
            }
            .padding(.horizontal, 20)
            .padding(.top, 32)

            Spacer()

            FilledPrimaryButton(texto: "Iniciar sesión", action: iniciarSesion)
                .padding(20)
        }
        .background(Color.fondoBodega.ignoresSafeArea())
        .alert("Revisa tus datos", isPresented: $mostrarError) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text(mensajeError)
        }
    }

    private func iniciarSesion() {
        guard dni.count == 8, dni.allSatisfy({ $0.isNumber }) else {
            mensajeError = "El DNI debe tener 8 números."
            mostrarError = true
            return
        }
        guard password.count >= 4 else {
            mensajeError = "La contraseña debe tener al menos 4 caracteres."
            mostrarError = true
            return
        }
        alIniciarSesion()
    }
}

#Preview {
    LoginView { print("sesión iniciada") }
}
