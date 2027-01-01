public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateSort: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.RecommendationsAggregateSort.Aggregation?
        public var expression: String?
        public var order: Datadog.RecommendationsAggregateSort.Order?
        public var type: Datadog.RecommendationsAggregateSort.TypeValue?

        public init(
            aggregation: Datadog.RecommendationsAggregateSort.Aggregation? = nil,
            expression: String? = nil,
            order: Datadog.RecommendationsAggregateSort.Order? = nil,
            type: Datadog.RecommendationsAggregateSort.TypeValue? = nil
        ) {
            self.aggregation = aggregation
            self.expression = expression
            self.order = order
            self.type = type
        }
    }
}

extension Datadog.RecommendationsAggregateSort.Aggregation {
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

extension Datadog.RecommendationsAggregateSort.Order {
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

extension Datadog.RecommendationsAggregateSort.TypeValue {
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

extension Datadog.RecommendationsAggregateSort {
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

extension Datadog.RecommendationsAggregateSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.RecommendationsAggregateSort {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alphabetical
        case measure
        case other(String)
    }
}
