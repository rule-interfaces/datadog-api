public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunburstWidgetLegendTable: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SunburstWidgetLegendTable.TypeValue

        public init(type: Datadog.SunburstWidgetLegendTable.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.SunburstWidgetLegendTable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "table": .table
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .table: "table"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.SunburstWidgetLegendTable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case table
        case none
        case other(String)
    }
}
