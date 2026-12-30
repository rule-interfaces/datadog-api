public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridSortByValue: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.HeatgridSortByValue.Aggregation
        public var order: Datadog.HeatgridSortByValue.Order
        public let property: Datadog.HeatgridSortByValue.Property

        public init(aggregation: Datadog.HeatgridSortByValue.Aggregation, order: Datadog.HeatgridSortByValue.Order) {
            self.aggregation = aggregation
            self.order = order
            self.property = .value
        }

        private init(aggregation: Datadog.HeatgridSortByValue.Aggregation, order: Datadog.HeatgridSortByValue.Order, property: Datadog.HeatgridSortByValue.Property) {
            self.aggregation = aggregation
            self.order = order
            self.property = property
        }
    }
}

extension Datadog.HeatgridSortByValue.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Datadog.HeatgridSortByValue.Order {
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

extension Datadog.HeatgridSortByValue.Property {
    public var description: String { rawValue }
}

extension Datadog.HeatgridSortByValue {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case min
        case max
        case sum
        case other(String)
    }
}

extension Datadog.HeatgridSortByValue {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.HeatgridSortByValue {
    public enum Property: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case value
    }
}
