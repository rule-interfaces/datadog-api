public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostCurrency: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CostCurrency.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .costCurrency
        }

        private init(id: String, type: Datadog.CostCurrency.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostCurrency.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostCurrency {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costCurrency = "cost_currency"
    }
}
