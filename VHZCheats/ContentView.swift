import SwiftUI

private enum VHZPalette {
    static let background = Color(red: 0.035, green: 0.039, blue: 0.047)
    static let panel = Color(red: 0.095, green: 0.105, blue: 0.12)
    static let silver = Color(red: 0.72, green: 0.74, blue: 0.78)
    static let light = Color(red: 0.91, green: 0.92, blue: 0.94)
}

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [VHZPalette.background, Color.black], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("VHZ CHEATS")
                                .font(.system(size: 25, weight: .black, design: .rounded))
                                .tracking(2.2)
                                .foregroundStyle(VHZPalette.light)
                            Text("CENTRAL VHZ")
                                .font(.system(size: 10, weight: .bold, design: .rounded))
                                .tracking(3)
                                .foregroundStyle(VHZPalette.silver)
                        }
                        Spacer()
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 19, weight: .semibold))
                            .foregroundStyle(VHZPalette.silver)
                            .padding(14)
                            .background(VHZPalette.panel, in: Circle())
                    }
                    .padding(.top, 18)

                    VStack(spacing: 14) {
                        Image("BrandLogo")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 142, height: 142)
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: 24).stroke(VHZPalette.silver.opacity(0.45), lineWidth: 1))
                        Text("BEM-VINDO À VHZ")
                            .font(.system(size: 19, weight: .heavy, design: .rounded))
                            .tracking(1.4)
                            .foregroundStyle(VHZPalette.light)
                        Text("Seu espaço VHZ em um só lugar.")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(VHZPalette.silver)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 26)
                    .background(VHZPalette.panel.opacity(0.82), in: RoundedRectangle(cornerRadius: 26))
                    .overlay(RoundedRectangle(cornerRadius: 26).stroke(.white.opacity(0.07), lineWidth: 1))

                    VStack(alignment: .leading, spacing: 12) {
                        Label("INFORMAÇÕES", systemImage: "info.circle.fill")
                            .font(.system(size: 12, weight: .bold))
                            .tracking(1.5)
                            .foregroundStyle(VHZPalette.silver)
                        Text("Aplicativo de apresentação VHZ CHEATS")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(VHZPalette.light)
                        Text("Esta versão contém somente a identidade visual e uma tela inicial. Não inclui modificações de jogos, exploração de kernel, evasão ou acesso não autorizado.")
                            .font(.system(size: 13))
                            .foregroundStyle(VHZPalette.silver)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .background(VHZPalette.panel.opacity(0.72), in: RoundedRectangle(cornerRadius: 22))

                    Text("VHZ CHEATS • GRAPHITE EDITION")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .tracking(2)
                        .foregroundStyle(VHZPalette.silver.opacity(0.7))
                        .padding(.top, 6)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
        }
    }
}
