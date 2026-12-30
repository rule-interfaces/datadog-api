public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiPromptsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiPromptResponseData]

        public init(data: [Datadog.AiPromptResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleRevisionRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomRuleRevisionInputAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.CustomRuleRevisionInputAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
