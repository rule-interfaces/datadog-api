public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Datadog.LLMObsInferenceContentValue

        public init(type: String, value: Datadog.LLMObsInferenceContentValue) {
            self.type = type
            self.value = value
        }
    }
}
