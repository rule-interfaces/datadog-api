public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStreamComputeItems: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.ListStreamComputeItems.Aggregation
        public var facet: String?

        public init(aggregation: Datadog.ListStreamComputeItems.Aggregation, facet: String? = nil) {
            self.aggregation = aggregation
            self.facet = facet
        }
    }
}

extension Datadog.ListStreamComputeItems.Aggregation {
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
            case "earliest": .earliest
            case "latest": .latest
            case "most_frequent": .mostFrequent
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
        case .earliest: "earliest"
        case .latest: "latest"
        case .mostFrequent: "most_frequent"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamComputeItems {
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
        case earliest
        case latest
        case mostFrequent
        case other(String)
    }
}
