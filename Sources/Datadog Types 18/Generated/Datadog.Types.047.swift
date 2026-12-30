public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessSummariesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ProcessSummary]?
        public var meta: Datadog.ProcessSummariesMeta?

        public init(data: [Datadog.ProcessSummary]? = nil, meta: Datadog.ProcessSummariesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
