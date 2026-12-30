public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarInterval: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.CalendarInterval.TypeValue
        public var alignment: String?
        public var quantity: Int64?
        public var timezone: String?

        public init(type: Datadog.CalendarInterval.TypeValue, alignment: String? = nil, quantity: Int64? = nil, timezone: String? = nil) {
            self.type = type
            self.alignment = alignment
            self.quantity = quantity
            self.timezone = timezone
        }
    }
}

extension Datadog.CalendarInterval.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            case "quarter": .quarter
            case "minute": .minute
            case "hour": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .quarter: "quarter"
        case .minute: "minute"
        case .hour: "hour"
        case .other(let value): value
        }
    }
}

extension Datadog.CalendarInterval {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case quarter
        case minute
        case hour
        case other(String)
    }
}
