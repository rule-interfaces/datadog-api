public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsTraceAnnotatedInteractionItem: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.LLMObsAnnotationItem]
        public var canAnnotate: Bool
        public var contentId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Datadog.LLMObsTraceAnnotatedInteractionItem.TypeValue

        public init(
            annotations: [Datadog.LLMObsAnnotationItem],
            canAnnotate: Bool,
            contentId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Datadog.LLMObsTraceAnnotatedInteractionItem.TypeValue
        ) {
            self.annotations = annotations
            self.canAnnotate = canAnnotate
            self.contentId = contentId
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.type = type
        }
    }
}

extension Datadog.LLMObsTraceAnnotatedInteractionItem.TypeValue {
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

extension Datadog.LLMObsTraceAnnotatedInteractionItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case experimentTrace
        case session
        case other(String)
    }
}
