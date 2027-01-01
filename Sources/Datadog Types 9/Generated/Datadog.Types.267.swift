public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetNewLiveSpan: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.WidgetNewLiveSpan.TypeValue
        public var unit: Datadog.WidgetNewLiveSpan.Unit
        public var value: Int64
        public var hideIncompleteCostData: Bool?

        public init(unit: Datadog.WidgetNewLiveSpan.Unit, value: Int64, hideIncompleteCostData: Bool? = nil) {
            self.unit = unit
            self.value = value
            self.hideIncompleteCostData = hideIncompleteCostData
            self.type = .live
        }

        private init(type: Datadog.WidgetNewLiveSpan.TypeValue, unit: Datadog.WidgetNewLiveSpan.Unit, value: Int64, hideIncompleteCostData: Bool?) {
            self.type = type
            self.unit = unit
            self.value = value
            self.hideIncompleteCostData = hideIncompleteCostData
        }
    }
}

extension Datadog.WidgetNewLiveSpan.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WidgetNewLiveSpan.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "week": .week
            case "month": .month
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
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetNewLiveSpan {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case live
    }
}

extension Datadog.WidgetNewLiveSpan {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case month
        case year
        case other(String)
    }
}
