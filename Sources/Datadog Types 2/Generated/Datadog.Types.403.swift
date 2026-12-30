public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetListQuerySortField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var order: Datadog.DatasetListQuerySortField.Order

        public init(name: String, order: Datadog.DatasetListQuerySortField.Order) {
            self.name = name
            self.order = order
        }
    }
}

extension Datadog.DatasetListQuerySortField.Order {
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

extension Datadog.DatasetListQuerySortField {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
