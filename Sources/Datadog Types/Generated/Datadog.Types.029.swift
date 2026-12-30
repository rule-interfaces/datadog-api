public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsCustomEvalConfigData

        public init(data: Datadog.LLMObsCustomEvalConfigData) {
            self.data = data
        }
    }
}
