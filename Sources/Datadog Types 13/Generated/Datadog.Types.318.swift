public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsExtendedCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.ProductAnalyticsExtendedCompute.Aggregation
        public var interval: Double?
        public var metric: String?
        public var name: String?
        public var rollup: Datadog.CalendarInterval?

        public init(aggregation: Datadog.ProductAnalyticsExtendedCompute.Aggregation, interval: Double? = nil, metric: String? = nil, name: String? = nil, rollup: Datadog.CalendarInterval? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
            self.name = name
            self.rollup = rollup
        }
    }
}

extension Datadog.ProductAnalyticsExtendedCompute.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
            case "median": .median
            case "pc75": .pc75
            case "pc90": .pc90
            case "pc95": .pc95
            case "pc98": .pc98
            case "pc99": .pc99
            case "sum": .sum
            case "min": .min
            case "max": .max
            case "avg": .avg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cardinality: "cardinality"
        case .median: "median"
        case .pc75: "pc75"
        case .pc90: "pc90"
        case .pc95: "pc95"
        case .pc98: "pc98"
        case .pc99: "pc99"
        case .sum: "sum"
        case .min: "min"
        case .max: "max"
        case .avg: "avg"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsExtendedCompute {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
        case median
        case pc75
        case pc90
        case pc95
        case pc98
        case pc99
        case sum
        case min
        case max
        case avg
        case other(String)
    }
}
