public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunnelComparisonDuration: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.FunnelComparisonDuration.TypeValue
        public var customTimeframe: Datadog.FunnelComparisonCustomTimeframe?

        public init(type: Datadog.FunnelComparisonDuration.TypeValue, customTimeframe: Datadog.FunnelComparisonCustomTimeframe? = nil) {
            self.type = type
            self.customTimeframe = customTimeframe
        }
    }
}

extension Datadog.FunnelComparisonDuration.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "previous_timeframe": .previousTimeframe
            case "custom_timeframe": .customTimeframe
            case "previous_day": .previousDay
            case "previous_week": .previousWeek
            case "previous_month": .previousMonth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .previousTimeframe: "previous_timeframe"
        case .customTimeframe: "custom_timeframe"
        case .previousDay: "previous_day"
        case .previousWeek: "previous_week"
        case .previousMonth: "previous_month"
        case .other(let value): value
        }
    }
}

extension Datadog.FunnelComparisonDuration {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case previousTimeframe
        case customTimeframe
        case previousDay
        case previousWeek
        case previousMonth
        case other(String)
    }
}
