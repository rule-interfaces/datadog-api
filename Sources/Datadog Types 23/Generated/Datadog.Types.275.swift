public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum LLMObsPromptTemplate: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Datadog.LLMObsPromptChatTemplateItem])
        indirect case llmObsPromptAuthoringMessagesTemplate(Datadog.LLMObsPromptAuthoringMessagesTemplate)
        case other(JSON)
    }
}

extension Datadog.LLMObsPromptTemplate {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["messages"]) { return .llmObsPromptAuthoringMessagesTemplate(try Datadog.LLMObsPromptAuthoringMessagesTemplate.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Datadog.LLMObsPromptChatTemplateItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.LLMObsPromptChatTemplateItem.coder).json(value)
                case .llmObsPromptAuthoringMessagesTemplate(let value): try Datadog.LLMObsPromptAuthoringMessagesTemplate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
