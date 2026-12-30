public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryValueWidgetComparison: Hashable, Sendable, JSON.Coded {
        public var duration: Datadog.ComparisonDuration
        public var directionality: Datadog.QueryValueWidgetComparison.Directionality?
        public var type: Datadog.QueryValueWidgetComparison.TypeValue?

        public init(duration: Datadog.ComparisonDuration, directionality: Datadog.QueryValueWidgetComparison.Directionality? = nil, type: Datadog.QueryValueWidgetComparison.TypeValue? = nil) {
            self.duration = duration
            self.directionality = directionality
            self.type = type
        }
    }
}

extension Datadog.QueryValueWidgetComparison.Directionality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "increase_better": .increaseBetter
            case "decrease_better": .decreaseBetter
            case "neutral": .neutral
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .increaseBetter: "increase_better"
        case .decreaseBetter: "decrease_better"
        case .neutral: "neutral"
        case .other(let value): value
        }
    }
}

extension Datadog.QueryValueWidgetComparison.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "relative": .relative
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .relative: "relative"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Datadog.QueryValueWidgetComparison {
    public enum Directionality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case increaseBetter
        case decreaseBetter
        case neutral
        case other(String)
    }
}

extension Datadog.QueryValueWidgetComparison {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case relative
        case both
        case other(String)
    }
}
