public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDeleteAnnotationsDataResponse

        public init(data: Datadog.LLMObsDeleteAnnotationsDataResponse) {
            self.data = data
        }
    }
}
