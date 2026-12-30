public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilteringPageMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.MetricFilteringPagination

        public init(page: Datadog.MetricFilteringPagination) {
            self.page = page
        }
    }
}
