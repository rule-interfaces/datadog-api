public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionReturnCriteriaTimeInterval: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RetentionReturnCriteriaTimeInterval.TypeValue
        public var unit: Datadog.RetentionReturnCriteriaTimeInterval.Unit
        public var value: Double

        public init(unit: Datadog.RetentionReturnCriteriaTimeInterval.Unit, value: Double) {
            self.unit = unit
            self.value = value
            self.type = .fixed
        }

        private init(type: Datadog.RetentionReturnCriteriaTimeInterval.TypeValue, unit: Datadog.RetentionReturnCriteriaTimeInterval.Unit, value: Double) {
            self.type = type
            self.unit = unit
            self.value = value
        }
    }
}

extension Datadog.RetentionReturnCriteriaTimeInterval.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionReturnCriteriaTimeInterval.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .other(let value): value
        }
    }
}

extension Datadog.RetentionReturnCriteriaTimeInterval {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixed
    }
}

extension Datadog.RetentionReturnCriteriaTimeInterval {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case other(String)
    }
}
