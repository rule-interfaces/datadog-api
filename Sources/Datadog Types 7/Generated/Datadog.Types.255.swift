public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateSort: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.SpansAggregateSort.Aggregation?
        public var metric: String?
        public var order: Datadog.SpansAggregateSort.Order?
        public var type: Datadog.SpansAggregateSort.TypeValue?

        public init(
            aggregation: Datadog.SpansAggregateSort.Aggregation? = nil,
            metric: String? = nil,
            order: Datadog.SpansAggregateSort.Order? = nil,
            type: Datadog.SpansAggregateSort.TypeValue? = nil
        ) {
            self.aggregation = aggregation
            self.metric = metric
            self.order = order
            self.type = type
        }
    }
}

extension Datadog.SpansAggregateSort.Aggregation {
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
        case .other(let value): value
        }
    }
}

extension Datadog.SpansAggregateSort.Order {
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

extension Datadog.SpansAggregateSort.TypeValue {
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

extension Datadog.SpansAggregateSort {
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
        case other(String)
    }
}

extension Datadog.SpansAggregateSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.SpansAggregateSort {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alphabetical
        case measure
        case other(String)
    }
}
