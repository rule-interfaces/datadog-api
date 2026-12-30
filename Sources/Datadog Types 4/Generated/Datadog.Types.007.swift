public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsOpenAIMetadata: Hashable, Sendable, JSON.Coded {
        public var reasoningEffort: Datadog.LLMObsOpenAIMetadata.ReasoningEffort?
        public var reasoningSummary: Datadog.LLMObsOpenAIMetadata.ReasoningSummary?

        public init(reasoningEffort: Datadog.LLMObsOpenAIMetadata.ReasoningEffort? = nil, reasoningSummary: Datadog.LLMObsOpenAIMetadata.ReasoningSummary? = nil) {
            self.reasoningEffort = reasoningEffort
            self.reasoningSummary = reasoningSummary
        }
    }
}

extension Datadog.LLMObsOpenAIMetadata.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsOpenAIMetadata.ReasoningSummary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsOpenAIMetadata {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}

extension Datadog.LLMObsOpenAIMetadata {
    public enum ReasoningSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
