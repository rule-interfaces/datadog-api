public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsTraceInteractionItem: Hashable, Sendable, JSON.Coded {
        public var contentId: String
        public var type: Datadog.LLMObsTraceInteractionItem.TypeValue

        public init(contentId: String, type: Datadog.LLMObsTraceInteractionItem.TypeValue) {
            self.contentId = contentId
            self.type = type
        }
    }
}

extension Datadog.LLMObsTraceInteractionItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trace": .trace
            case "experiment_trace": .experimentTrace
            case "session": .session
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "trace"
        case .experimentTrace: "experiment_trace"
        case .session: "session"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsTraceInteractionItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case experimentTrace
        case session
        case other(String)
    }
}
