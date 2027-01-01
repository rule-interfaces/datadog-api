public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListSort: Hashable, Sendable, JSON.Coded {
        public var facet: String?
        public var order: Datadog.ProductAnalyticsAnalyticsListSort.Order?

        public init(facet: String? = nil, order: Datadog.ProductAnalyticsAnalyticsListSort.Order? = nil) {
            self.facet = facet
            self.order = order
        }
    }
}

extension Datadog.ProductAnalyticsAnalyticsListSort.Order {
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

extension Datadog.ProductAnalyticsAnalyticsListSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
