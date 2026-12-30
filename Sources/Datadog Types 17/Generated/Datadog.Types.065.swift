public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsConfigResponseData

        public init(data: Datadog.LLMObsPatternsConfigResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTriggerResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsTriggerResponseData

        public init(data: Datadog.LLMObsPatternsTriggerResponseData) {
            self.data = data
        }
    }
}
