public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAttributionAggregatesBody: Hashable, Sendable, JSON.Coded {
        public var aggType: String?
        public var field: String?
        public var value: Double?

        public init(aggType: String? = nil, field: String? = nil, value: Double? = nil) {
            self.aggType = aggType
            self.field = field
            self.value = value
        }
    }
}
