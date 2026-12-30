public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaLimit: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var order: Datadog.FormulaLimit.Order?

        public init(count: Int32? = nil, order: Datadog.FormulaLimit.Order? = nil) {
            self.count = count
            self.order = order
        }
    }
}

extension Datadog.FormulaLimit.Order {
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

extension Datadog.FormulaLimit {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
