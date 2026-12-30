public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsDatasetVersionData]

        public init(data: [Datadog.LLMObsDatasetVersionData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsDatasetDataResponse]
        public var meta: Datadog.LLMObsCursorMeta?

        public init(data: [Datadog.LLMObsDatasetDataResponse], meta: Datadog.LLMObsCursorMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
