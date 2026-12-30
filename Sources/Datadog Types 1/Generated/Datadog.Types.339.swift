public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelReasoningControl: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.AiGatewayModelReasoningControl.TypeValue
        public var effortLevels: [String?]?
        public var maxBudgetTokens: Int64?
        public var minBudgetTokens: Int64?

        public init(type: Datadog.AiGatewayModelReasoningControl.TypeValue, effortLevels: [String?]? = nil, maxBudgetTokens: Int64? = nil, minBudgetTokens: Int64? = nil) {
            self.type = type
            self.effortLevels = effortLevels
            self.maxBudgetTokens = maxBudgetTokens
            self.minBudgetTokens = minBudgetTokens
        }
    }
}

extension Datadog.AiGatewayModelReasoningControl.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "toggle": .toggle
            case "effort": .effort
            case "budget_tokens": .budgetTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toggle: "toggle"
        case .effort: "effort"
        case .budgetTokens: "budget_tokens"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelReasoningControl {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toggle
        case effort
        case budgetTokens
        case other(String)
    }
}
