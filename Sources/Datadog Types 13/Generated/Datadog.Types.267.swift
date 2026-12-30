public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsScalarColumnMeta: Hashable, Sendable, JSON.Coded {
        public var unit: [Datadog.ProductAnalyticsUnit]?

        public init(unit: [Datadog.ProductAnalyticsUnit]? = nil) {
            self.unit = unit
        }
    }
}
