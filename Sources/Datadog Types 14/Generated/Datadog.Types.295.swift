public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitSort: Hashable, Sendable, JSON.Coded {
        public var order: Datadog.SplitSort.Order
        public var compute: Datadog.SplitConfigSortCompute?

        public init(order: Datadog.SplitSort.Order, compute: Datadog.SplitConfigSortCompute? = nil) {
            self.order = order
            self.compute = compute
        }
    }
}

extension Datadog.SplitSort.Order {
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

extension Datadog.SplitSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
