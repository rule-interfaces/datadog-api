public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationsDataResponse

        public init(data: Datadog.LLMObsAnnotationsDataResponse) {
            self.data = data
        }
    }
}
