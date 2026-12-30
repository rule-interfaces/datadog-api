public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLiveTimeframe: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DashboardLiveTimeframe.TypeValue
        public var unit: Datadog.DashboardLiveTimeframe.Unit
        public var value: Int64

        public init(unit: Datadog.DashboardLiveTimeframe.Unit, value: Int64) {
            self.unit = unit
            self.value = value
            self.type = .live
        }

        private init(type: Datadog.DashboardLiveTimeframe.TypeValue, unit: Datadog.DashboardLiveTimeframe.Unit, value: Int64) {
            self.type = type
            self.unit = unit
            self.value = value
        }
    }
}

extension Datadog.DashboardLiveTimeframe.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DashboardLiveTimeframe.Unit {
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

extension Datadog.DashboardLiveTimeframe {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case live
    }
}

extension Datadog.DashboardLiveTimeframe {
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
