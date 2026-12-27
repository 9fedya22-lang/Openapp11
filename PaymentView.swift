import SwiftUI

struct PaymentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "wave.3.right")
                    .font(.system(size: 54))
                    .padding(24)
                    .background(.white.opacity(0.08), in: Circle())
                Text("Оплата по Bluetooth")
                    .font(.title2.bold())
                Text("Здесь будет подключение к официально поддерживаемому платёжному сервису. Само обнаружение BLE-устройств не позволяет безопасно или законно инициировать банковский платёж.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                Label("Платежи пока недоступны", systemImage: "lock.fill")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 14).padding(.vertical, 10)
                    .background(.white.opacity(0.08), in: Capsule())
            }
            .padding(28)
            .navigationTitle("Оплата")
        }
    }
}
