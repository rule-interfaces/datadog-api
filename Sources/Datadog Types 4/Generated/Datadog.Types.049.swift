public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnthropicThinkingConfig: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.LLMObsAnthropicThinkingConfig.TypeValue
        public var budgetTokens: Int64?

        public init(type: Datadog.LLMObsAnthropicThinkingConfig.TypeValue, budgetTokens: Int64? = nil) {
            self.type = type
            self.budgetTokens = budgetTokens
        }
    }
}

extension Datadog.LLMObsAnthropicThinkingConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "adaptive": .adaptive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .adaptive: "adaptive"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsAnthropicThinkingConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case adaptive
        case other(String)
    }
}
