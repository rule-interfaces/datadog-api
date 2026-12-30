public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionEventQueryGroupBySort: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Aggregation
        public var metric: String?
        public var order: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Order?

        public init(
            aggregation: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Aggregation,
            metric: String? = nil,
            order: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Order? = nil
        ) {
            self.aggregation = aggregation
            self.metric = metric
            self.order = order
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Aggregation {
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

extension Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort.Order {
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

extension Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort {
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

extension Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
