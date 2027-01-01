public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyNetworkQuerySort: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var order: Datadog.SankeyNetworkQuerySort.Order?

        public init(field: String? = nil, order: Datadog.SankeyNetworkQuerySort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension Datadog.SankeyNetworkQuerySort.Order {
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

extension Datadog.SankeyNetworkQuerySort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
