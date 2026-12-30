public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsProjectsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsProjectDataResponse]
        public var meta: Datadog.LLMObsCursorMeta?

        public init(data: [Datadog.LLMObsProjectDataResponse], meta: Datadog.LLMObsCursorMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
