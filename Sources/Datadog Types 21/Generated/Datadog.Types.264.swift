public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum LLMObsAnnotatedInteractionItem: Hashable, Sendable, JSON.Coded {
        indirect case llmObsTraceAnnotatedInteractionItem(Datadog.LLMObsTraceAnnotatedInteractionItem)
        indirect case llmObsDisplayBlockAnnotatedInteractionItem(Datadog.LLMObsDisplayBlockAnnotatedInteractionItem)
        case other(JSON)
    }
}

extension Datadog.LLMObsAnnotatedInteractionItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("display_block") {
                    return .llmObsDisplayBlockAnnotatedInteractionItem(try Datadog.LLMObsDisplayBlockAnnotatedInteractionItem.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["id", "type", "content_id", "created_at", "modified_at", "can_annotate", "annotations"]) {
                    return .llmObsTraceAnnotatedInteractionItem(try Datadog.LLMObsTraceAnnotatedInteractionItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmObsTraceAnnotatedInteractionItem(let value): try Datadog.LLMObsTraceAnnotatedInteractionItem.coder.json(value)
                case .llmObsDisplayBlockAnnotatedInteractionItem(let value): try Datadog.LLMObsDisplayBlockAnnotatedInteractionItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
