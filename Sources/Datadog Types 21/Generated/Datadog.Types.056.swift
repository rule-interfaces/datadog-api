public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsRunStatusResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsRunStatusResponseData

        public init(data: Datadog.LLMObsPatternsRunStatusResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTemplatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsTemplatesResponseData

        public init(data: Datadog.LLMObsPatternsTemplatesResponseData) {
            self.data = data
        }
    }
}
