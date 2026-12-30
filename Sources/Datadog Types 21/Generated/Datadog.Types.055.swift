public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsClusteredPointsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsClusteredPointsResponseData

        public init(data: Datadog.LLMObsPatternsClusteredPointsResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsConfigsResponseData

        public init(data: Datadog.LLMObsPatternsConfigsResponseData) {
            self.data = data
        }
    }
}
