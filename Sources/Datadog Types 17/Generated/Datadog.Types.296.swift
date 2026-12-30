public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigPromptContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Datadog.LLMObsCustomEvalConfigPromptContentValue

        public init(type: String, value: Datadog.LLMObsCustomEvalConfigPromptContentValue) {
            self.type = type
            self.value = value
        }
    }
}
