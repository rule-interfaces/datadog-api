public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LLMObsAnnotationQueueInteractionResponseItem: Hashable, Sendable, JSON.Coded {
        indirect case llmObsTraceInteractionResponseItem(Datadog.LLMObsTraceInteractionResponseItem)
        indirect case llmObsDisplayBlockInteractionResponseItem(Datadog.LLMObsDisplayBlockInteractionResponseItem)
        case other(JSON)
    }
}

extension Datadog.LLMObsAnnotationQueueInteractionResponseItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("display_block") {
                    return .llmObsDisplayBlockInteractionResponseItem(try Datadog.LLMObsDisplayBlockInteractionResponseItem.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["id", "type", "content_id", "already_existed", "created_at", "modified_at"]) {
                    return .llmObsTraceInteractionResponseItem(try Datadog.LLMObsTraceInteractionResponseItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmObsTraceInteractionResponseItem(let value): try Datadog.LLMObsTraceInteractionResponseItem.coder.json(value)
                case .llmObsDisplayBlockInteractionResponseItem(let value): try Datadog.LLMObsDisplayBlockInteractionResponseItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
