import Foundation
import Combine

@MainActor
final class CardStore: ObservableObject {
    @Published private(set) var cards: [BankCard] = [] {
        didSet { save() }
    }

    private let storageKey = "openpay.cards.metadata"

    init() { load() }

    func add(_ card: BankCard) {
        var newCard = card
        if cards.isEmpty { newCard.isDefault = true }
        cards.append(newCard)
    }

    func remove(_ card: BankCard) {
        cards.removeAll { $0.id == card.id }
        if !cards.isEmpty && !cards.contains(where: { $0.isDefault }) {
            cards[0].isDefault = true
        }
    }

    func makeDefault(_ card: BankCard) {
        for index in cards.indices {
            cards[index].isDefault = cards[index].id == card.id
        }
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(cards) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([BankCard].self, from: data) else { return }
        cards = decoded
    }
}
