public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetDataResponse

        public init(data: Datadog.LLMObsDatasetDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveOrder: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsArchiveOrderDefinition?

        public init(data: Datadog.LogsArchiveOrderDefinition? = nil) {
            self.data = data
        }
    }
}
