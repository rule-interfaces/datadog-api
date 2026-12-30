public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricPaginationMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.MetricMetaPage?

        public init(pagination: Datadog.MetricMetaPage? = nil) {
            self.pagination = pagination
        }
    }
}
