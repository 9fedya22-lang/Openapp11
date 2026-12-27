import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: CardStore
    @State private var showingAddCard = false
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        header
                        paymentStatus
                        HStack {
                            Text("Мои карты").font(.title2.bold())
                            Spacer()
                            Button { showingAddCard = true } label: {
                                Label("Добавить", systemImage: "plus")
                                    .font(.subheadline.weight(.semibold))
                            }
                        }
                        if store.cards.isEmpty {
                            ContentUnavailableView(
                                "Пока нет карт",
                                systemImage: "creditcard",
                                description: Text("Добавь карту, указав только её название и последние 4 цифры.")
                            )
                            .padding(.top, 18)
                        } else {
                            ForEach(store.cards) { card in
                                CardTile(card: card)
                                    .contextMenu {
                                        Button("Сделать основной") { store.makeDefault(card) }
                                        Button("Удалить", role: .destructive) { store.remove(card) }
                                    }
                            }
                        }
                        Text("OpenPay пока управляет только отображаемыми данными карт. Реальные платежи не выполняются.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .padding(.top, 6)
                    }
                    .padding()
                }
                .background(Color(uiColor: .systemBackground))
                .navigationBarHidden(true)
                .sheet(isPresented: $showingAddCard) { AddCardView() }
            }
            .tabItem { Label("Карты", systemImage: "creditcard") }
            .tag(0)

            PaymentView()
                .tabItem { Label("Оплата", systemImage: "wave.3.right") }
                .tag(1)

            HistoryView()
                .tabItem { Label("История", systemImage: "clock") }
                .tag(2)
        }
        .tint(.white)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("OPENPAY")
                .font(.caption.weight(.bold))
                .tracking(3)
                .foregroundStyle(.secondary)
            Text("Твои карты. Один кошелёк.")
                .font(.largeTitle.bold())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 12)
    }

    private var paymentStatus: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Платёжный модуль", systemImage: "wave.3.right")
                .font(.headline)
            Text("Интерфейс готов к подключению официального платёжного провайдера. Поддержка BLE-оплаты пока не реализована.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 18))
    }
}

struct CardTile: View {
    let card: BankCard

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text(card.bankName.uppercased())
                    .font(.caption.bold()).tracking(1.2)
                Spacer()
                if card.isDefault {
                    Text("ОСНОВНАЯ")
                        .font(.system(size: 9, weight: .bold))
                        .padding(.horizontal, 9).padding(.vertical, 5)
                        .background(.white.opacity(0.18), in: Capsule())
                }
            }
            Spacer()
            Text("••••  ••••  ••••  \(card.lastFour)")
                .font(.title3.monospaced().weight(.medium))
            HStack {
                Text(card.cardName)
                Spacer()
                Text(card.network.uppercased()).font(.caption.bold())
            }
            .font(.subheadline)
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(height: 175)
        .background(
            LinearGradient(colors: [.indigo, .black], startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

#Preview {
    ContentView().environmentObject(CardStore())
}
