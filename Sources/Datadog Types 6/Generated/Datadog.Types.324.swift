public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionAggregationTarget: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ProductAnalyticsRetentionAggregationTarget.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .aggregation
        }

        private init(type: Datadog.ProductAnalyticsRetentionAggregationTarget.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionAggregationTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionAggregationTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregation
    }
}
