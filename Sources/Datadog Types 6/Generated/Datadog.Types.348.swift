public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsCalendarInterval: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.ProductAnalyticsCalendarInterval.TypeValue
        public var alignment: String?
        public var quantity: Int64?
        public var timezone: String?

        public init(type: Datadog.ProductAnalyticsCalendarInterval.TypeValue, alignment: String? = nil, quantity: Int64? = nil, timezone: String? = nil) {
            self.type = type
            self.alignment = alignment
            self.quantity = quantity
            self.timezone = timezone
        }
    }
}

extension Datadog.ProductAnalyticsCalendarInterval.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "week": .week
            case "month": .month
            case "quarter": .quarter
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minute: "minute"
        case .hour: "hour"
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .quarter: "quarter"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsCalendarInterval {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}
