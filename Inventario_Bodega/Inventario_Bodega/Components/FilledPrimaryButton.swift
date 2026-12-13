import SwiftUI

struct FilledPrimaryButton: View {
    let texto: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(texto)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(Color.verdeBodega)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

#Preview {
    FilledPrimaryButton(texto: "Continuar") { print("ejemplo") }
        .padding()
}
