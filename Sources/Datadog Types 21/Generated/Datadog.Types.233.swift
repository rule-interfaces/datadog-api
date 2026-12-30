public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsScalarResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.ProductAnalyticsScalarColumn]?

        public init(columns: [Datadog.ProductAnalyticsScalarColumn]? = nil) {
            self.columns = columns
        }
    }
}
