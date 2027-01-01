public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionPeriod: Hashable, Sendable, JSON.Coded {
        public var unit: String?
        public var value: Int64?

        public init(unit: String? = nil, value: Int64? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}
