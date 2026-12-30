public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceTool: Hashable, Sendable, JSON.Coded {
        public var function: Datadog.LLMObsInferenceFunction
        public var type: String

        public init(function: Datadog.LLMObsInferenceFunction, type: String) {
            self.function = function
            self.type = type
        }
    }
}
