public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LLMObsAnnotationQueueInteractionItem: Hashable, Sendable, JSON.Coded {
        indirect case llmObsTraceInteractionItem(Datadog.LLMObsTraceInteractionItem)
        indirect case llmObsDisplayBlockInteractionItem(Datadog.LLMObsDisplayBlockInteractionItem)
        case other(JSON)
    }
}

extension Datadog.LLMObsAnnotationQueueInteractionItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("display_block") { return .llmObsDisplayBlockInteractionItem(try Datadog.LLMObsDisplayBlockInteractionItem.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["type", "content_id"]) { return .llmObsTraceInteractionItem(try Datadog.LLMObsTraceInteractionItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmObsTraceInteractionItem(let value): try Datadog.LLMObsTraceInteractionItem.coder.json(value)
                case .llmObsDisplayBlockInteractionItem(let value): try Datadog.LLMObsDisplayBlockInteractionItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
