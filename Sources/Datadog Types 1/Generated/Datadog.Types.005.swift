public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.CIAppCompute.Aggregation
        public var interval: String?
        public var metric: String?
        public var type: Datadog.CIAppCompute.TypeValue?

        public init(aggregation: Datadog.CIAppCompute.Aggregation, interval: String? = nil, metric: String? = nil, type: Datadog.CIAppCompute.TypeValue? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
            self.type = type
        }
    }
}

extension Datadog.CIAppCompute.Aggregation {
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
            case "median": .median
            case "latest": .latest
            case "earliest": .earliest
            case "most_frequent": .mostFrequent
            case "delta": .delta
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
        case .median: "median"
        case .latest: "latest"
        case .earliest: "earliest"
        case .mostFrequent: "most_frequent"
        case .delta: "delta"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppCompute.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeseries": .timeseries
            case "total": .total
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeseries: "timeseries"
        case .total: "total"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppCompute {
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
        case median
        case latest
        case earliest
        case mostFrequent
        case delta
        case other(String)
    }
}

extension Datadog.CIAppCompute {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case total
        case other(String)
    }
}
