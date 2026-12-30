public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnthropicMetadata: Hashable, Sendable, JSON.Coded {
        public var effort: Datadog.LLMObsAnthropicMetadata.Effort?
        public var thinking: Datadog.LLMObsAnthropicThinkingConfig?

        public init(effort: Datadog.LLMObsAnthropicMetadata.Effort? = nil, thinking: Datadog.LLMObsAnthropicThinkingConfig? = nil) {
            self.effort = effort
            self.thinking = thinking
        }
    }
}

extension Datadog.LLMObsAnthropicMetadata.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsAnthropicMetadata {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case max
        case other(String)
    }
}
