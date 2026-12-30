public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEventsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentEventsV2DataResponse
        public var meta: Datadog.LLMObsCursorMeta?

        public init(data: Datadog.LLMObsExperimentEventsV2DataResponse, meta: Datadog.LLMObsCursorMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
