public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricCustomAggregation: Hashable, Sendable, JSON.Coded {
        public var space: Datadog.MetricCustomAggregation.Space
        public var time: Datadog.MetricCustomAggregation.Time

        public init(space: Datadog.MetricCustomAggregation.Space, time: Datadog.MetricCustomAggregation.Time) {
            self.space = space
            self.time = time
        }
    }
}

extension Datadog.MetricCustomAggregation.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "max": .max
            case "min": .min
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .max: "max"
        case .min: "min"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricCustomAggregation.Time {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "count": .count
            case "max": .max
            case "min": .min
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .count: "count"
        case .max: "max"
        case .min: "min"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricCustomAggregation {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case max
        case min
        case sum
        case other(String)
    }
}

extension Datadog.MetricCustomAggregation {
    public enum Time: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case count
        case max
        case min
        case sum
        case other(String)
    }
}
