public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionByTraceItem: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.LLMObsAnnotationItem]
        public var canAnnotate: Bool
        public var contentId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var queueId: String
        public var queueName: String
        public var type: Datadog.LLMObsAnnotatedInteractionByTraceItem.TypeValue
        public var displayBlock: [Datadog.LLMObsContentBlock]?

        public init(
            annotations: [Datadog.LLMObsAnnotationItem],
            canAnnotate: Bool,
            contentId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            queueId: String,
            queueName: String,
            type: Datadog.LLMObsAnnotatedInteractionByTraceItem.TypeValue,
            displayBlock: [Datadog.LLMObsContentBlock]? = nil
        ) {
            self.annotations = annotations
            self.canAnnotate = canAnnotate
            self.contentId = contentId
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.queueId = queueId
            self.queueName = queueName
            self.type = type
            self.displayBlock = displayBlock
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionByTraceItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trace": .trace
            case "experiment_trace": .experimentTrace
            case "session": .session
            case "display_block": .displayBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "trace"
        case .experimentTrace: "experiment_trace"
        case .session: "session"
        case .displayBlock: "display_block"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionByTraceItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case experimentTrace
        case session
        case displayBlock
        case other(String)
    }
}
