public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.RecommendationsAggregateCompute.Aggregation
        public var expression: String?
        public var interval: String?
        public var output: String?
        public var type: Datadog.RecommendationsAggregateCompute.TypeValue?

        public init(
            aggregation: Datadog.RecommendationsAggregateCompute.Aggregation,
            expression: String? = nil,
            interval: String? = nil,
            output: String? = nil,
            type: Datadog.RecommendationsAggregateCompute.TypeValue? = nil
        ) {
            self.aggregation = aggregation
            self.expression = expression
            self.interval = interval
            self.output = output
            self.type = type
        }
    }
}

extension Datadog.RecommendationsAggregateCompute.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
            case "sum": .sum
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "median": .median
            case "pc75": .pc75
            case "pc90": .pc90
            case "pc95": .pc95
            case "pc98": .pc98
            case "pc99": .pc99
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cardinality: "cardinality"
        case .sum: "sum"
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .median: "median"
        case .pc75: "pc75"
        case .pc90: "pc90"
        case .pc95: "pc95"
        case .pc98: "pc98"
        case .pc99: "pc99"
        case .other(let value): value
        }
    }
}

extension Datadog.RecommendationsAggregateCompute.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "total": .total
            case "timeseries": .timeseries
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .total: "total"
        case .timeseries: "timeseries"
        case .other(let value): value
        }
    }
}

extension Datadog.RecommendationsAggregateCompute {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
        case sum
        case avg
        case min
        case max
        case median
        case pc75
        case pc90
        case pc95
        case pc98
        case pc99
        case other(String)
    }
}

extension Datadog.RecommendationsAggregateCompute {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case total
        case timeseries
        case other(String)
    }
}
