import Foundation

struct BankCard: Identifiable, Codable, Equatable {
    var id = UUID()
    var bankName: String
    var cardName: String
    var lastFour: String
    var network: String
    var isDefault: Bool = false
}
