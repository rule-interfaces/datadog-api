public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionCalendarTimeInterval: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ProductAnalyticsRetentionCalendarTimeInterval.TypeValue
        public var value: Datadog.ProductAnalyticsCalendarInterval

        public init(value: Datadog.ProductAnalyticsCalendarInterval) {
            self.value = value
            self.type = .calendar
        }

        private init(type: Datadog.ProductAnalyticsRetentionCalendarTimeInterval.TypeValue, value: Datadog.ProductAnalyticsCalendarInterval) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionCalendarTimeInterval.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionCalendarTimeInterval {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case calendar
    }
}
