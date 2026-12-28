public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bid: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: Bol.Advertising.Bid.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: Bol.Advertising.Bid.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Bol.Advertising.Bid.Currency {
    public var description: String { rawValue }
}

extension Bol.Advertising.Bid {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}
