public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSimpleSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationSimpleSearchDataResponse
        public var meta: Datadog.LLMObsExperimentationSimpleSearchMeta?

        public init(data: Datadog.LLMObsExperimentationSimpleSearchDataResponse, meta: Datadog.LLMObsExperimentationSimpleSearchMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
