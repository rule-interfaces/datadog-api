public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.EventsCompute.Aggregation
        public var interval: Int64?
        public var metric: String?

        public init(aggregation: Datadog.EventsCompute.Aggregation, interval: Int64? = nil, metric: String? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
        }
    }
}

extension Datadog.EventsCompute.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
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

extension Datadog.EventsCompute {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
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
