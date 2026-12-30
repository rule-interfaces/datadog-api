public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetGroupSort: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var order: Datadog.WidgetGroupSort.Order
        public let type: Datadog.WidgetGroupSort.TypeValue

        public init(name: String, order: Datadog.WidgetGroupSort.Order) {
            self.name = name
            self.order = order
            self.type = .group
        }

        private init(name: String, order: Datadog.WidgetGroupSort.Order, type: Datadog.WidgetGroupSort.TypeValue) {
            self.name = name
            self.order = order
            self.type = type
        }
    }
}

extension Datadog.WidgetGroupSort.Order {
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

extension Datadog.WidgetGroupSort.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WidgetGroupSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.WidgetGroupSort {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
