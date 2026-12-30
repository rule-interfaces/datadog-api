public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelGroupBySort: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var metric: String?
        public var order: Datadog.ProductAnalyticsFunnelGroupBySort.Order?

        public init(aggregation: String, metric: String? = nil, order: Datadog.ProductAnalyticsFunnelGroupBySort.Order? = nil) {
            self.aggregation = aggregation
            self.metric = metric
            self.order = order
        }
    }
}

extension Datadog.ProductAnalyticsFunnelGroupBySort.Order {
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

extension Datadog.ProductAnalyticsFunnelGroupBySort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
