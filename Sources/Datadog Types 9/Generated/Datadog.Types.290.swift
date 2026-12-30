public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetFormulaSort: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var order: Datadog.WidgetFormulaSort.Order
        public let type: Datadog.WidgetFormulaSort.TypeValue

        public init(index: Int64, order: Datadog.WidgetFormulaSort.Order) {
            self.index = index
            self.order = order
            self.type = .formula
        }

        private init(index: Int64, order: Datadog.WidgetFormulaSort.Order, type: Datadog.WidgetFormulaSort.TypeValue) {
            self.index = index
            self.order = order
            self.type = type
        }
    }
}

extension Datadog.WidgetFormulaSort.Order {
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

extension Datadog.WidgetFormulaSort.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WidgetFormulaSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.WidgetFormulaSort {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formula
    }
}
