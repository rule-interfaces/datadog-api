public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LLMObsPromptChatTemplateItem: Hashable, Sendable, JSON.Coded {
        indirect case llmObsPromptChatMessage(Datadog.LLMObsPromptChatMessage)
        indirect case llmObsPromptMessagePlaceholder(Datadog.LLMObsPromptMessagePlaceholder)
        case other(JSON)
    }
}

extension Datadog.LLMObsPromptChatTemplateItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("placeholder") { return .llmObsPromptMessagePlaceholder(try Datadog.LLMObsPromptMessagePlaceholder.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["role", "content"]) { return .llmObsPromptChatMessage(try Datadog.LLMObsPromptChatMessage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmObsPromptChatMessage(let value): try Datadog.LLMObsPromptChatMessage.coder.json(value)
                case .llmObsPromptMessagePlaceholder(let value): try Datadog.LLMObsPromptMessagePlaceholder.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
