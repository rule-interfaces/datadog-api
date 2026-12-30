public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsOccurrenceSearch: Hashable, Sendable, JSON.Coded {
        public var occurrences: Datadog.ProductAnalyticsOccurrenceFilter?
        public var query: String?

        public init(occurrences: Datadog.ProductAnalyticsOccurrenceFilter? = nil, query: String? = nil) {
            self.occurrences = occurrences
            self.query = query
        }
    }
}
