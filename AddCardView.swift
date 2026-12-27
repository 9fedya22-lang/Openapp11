import SwiftUI

struct AddCardView: View {
    @EnvironmentObject private var store: CardStore
    @Environment(\.dismiss) private var dismiss
    @State private var bankName = ""
    @State private var cardName = ""
    @State private var lastFour = ""
    @State private var network = "МИР"

    var body: some View {
        NavigationStack {
            Form {
                Section("Данные для отображения") {
                    TextField("Банк", text: $bankName)
                    TextField("Название карты", text: $cardName)
                    TextField("Последние 4 цифры", text: $lastFour)
                        .keyboardType(.numberPad)
                        .onChange(of: lastFour) { value in
                            lastFour = String(value.filter(\.isNumber).prefix(4))
                        }
                    Picker("Платёжная система", selection: $network) {
                        Text("МИР").tag("МИР")
                        Text("Visa").tag("Visa")
                        Text("Mastercard").tag("Mastercard")
                        Text("Другая").tag("Другая")
                    }
                }
                Section {
                    Text("Не вводи полный номер карты, срок действия, CVV/CVC, PIN или банковские пароли. Эта версия хранит только отображаемые сведения.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Новая карта")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить") {
                        store.add(BankCard(
                            bankName: bankName.trimmingCharacters(in: .whitespaces),
                            cardName: cardName.trimmingCharacters(in: .whitespaces),
                            lastFour: lastFour,
                            network: network
                        ))
                        dismiss()
                    }
                    .disabled(bankName.isEmpty || cardName.isEmpty || lastFour.count != 4)
                }
            }
        }
    }
}
