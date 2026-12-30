public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var annotatedInteraction: Datadog.LLMObsAnnotatedInteractionItem
        public var events: [Datadog.LLMObsAnnotatedInteractionEvent]
        public var interactionType: Datadog.LLMObsAnnotatedInteractionDataAttributesResponse.InteractionType
        public var nextCursor: String?

        public init(
            annotatedInteraction: Datadog.LLMObsAnnotatedInteractionItem,
            events: [Datadog.LLMObsAnnotatedInteractionEvent],
            interactionType: Datadog.LLMObsAnnotatedInteractionDataAttributesResponse.InteractionType,
            nextCursor: String? = nil
        ) {
            self.annotatedInteraction = annotatedInteraction
            self.events = events
            self.interactionType = interactionType
            self.nextCursor = nextCursor
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionDataAttributesResponse.InteractionType {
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

extension Datadog.LLMObsAnnotatedInteractionDataAttributesResponse {
    public enum InteractionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case experimentTrace
        case session
        case displayBlock
        case other(String)
    }
}
