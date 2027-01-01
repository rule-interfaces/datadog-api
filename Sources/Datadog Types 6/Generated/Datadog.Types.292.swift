public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionIndexTarget: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ProductAnalyticsRetentionIndexTarget.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .index
        }

        private init(type: Datadog.ProductAnalyticsRetentionIndexTarget.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionIndexTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionIndexTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case index
    }
}
