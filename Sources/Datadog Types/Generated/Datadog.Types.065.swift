public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHistoricalJobsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.HistoricalJobResponseData]?
        public var meta: Datadog.HistoricalJobListMeta?

        public init(data: [Datadog.HistoricalJobResponseData]? = nil, meta: Datadog.HistoricalJobListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
