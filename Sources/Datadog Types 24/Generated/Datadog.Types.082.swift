public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IPAllowlistData?

        public init(data: Datadog.IPAllowlistData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsByTraceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse

        public init(data: Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse) {
            self.data = data
        }
    }
}
