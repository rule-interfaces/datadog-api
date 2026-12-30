public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogQueryDefinitionGroupBySort: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var order: Datadog.LogQueryDefinitionGroupBySort.Order
        public var facet: String?

        public init(aggregation: String, order: Datadog.LogQueryDefinitionGroupBySort.Order, facet: String? = nil) {
            self.aggregation = aggregation
            self.order = order
            self.facet = facet
        }
    }
}

extension Datadog.LogQueryDefinitionGroupBySort.Order {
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

extension Datadog.LogQueryDefinitionGroupBySort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
