public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LLMObsPromptAuthoringItem: Hashable, Sendable, JSON.Coded {
        indirect case llmObsPromptChatMessage(Datadog.LLMObsPromptChatMessage)
        indirect case llmObsPromptIncludeItem(Datadog.LLMObsPromptIncludeItem)
        case other(JSON)
    }
}

extension Datadog.LLMObsPromptAuthoringItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["role", "content"]) { return .llmObsPromptChatMessage(try Datadog.LLMObsPromptChatMessage.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["include"]) { return .llmObsPromptIncludeItem(try Datadog.LLMObsPromptIncludeItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmObsPromptChatMessage(let value): try Datadog.LLMObsPromptChatMessage.coder.json(value)
                case .llmObsPromptIncludeItem(let value): try Datadog.LLMObsPromptIncludeItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
