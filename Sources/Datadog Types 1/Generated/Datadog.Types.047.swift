public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppAggregateSort: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.CIAppAggregateSort.Aggregation?
        public var metric: String?
        public var order: Datadog.CIAppAggregateSort.Order?
        public var type: Datadog.CIAppAggregateSort.TypeValue?

        public init(
            aggregation: Datadog.CIAppAggregateSort.Aggregation? = nil,
            metric: String? = nil,
            order: Datadog.CIAppAggregateSort.Order? = nil,
            type: Datadog.CIAppAggregateSort.TypeValue? = nil
        ) {
            self.aggregation = aggregation
            self.metric = metric
            self.order = order
            self.type = type
        }
    }
}

extension Datadog.CIAppAggregateSort.Aggregation {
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

extension Datadog.CIAppAggregateSort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppAggregateSort.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alphabetical": .alphabetical
            case "measure": .measure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alphabetical: "alphabetical"
        case .measure: "measure"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppAggregateSort {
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

extension Datadog.CIAppAggregateSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.CIAppAggregateSort {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alphabetical
        case measure
        case other(String)
    }
}
