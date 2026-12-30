public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationSearchDataResponse
        public var meta: Datadog.LLMObsCursorMeta?

        public init(data: Datadog.LLMObsExperimentationSearchDataResponse, meta: Datadog.LLMObsCursorMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
