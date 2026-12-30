public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetFormula: Hashable, Sendable, JSON.Coded {
        public var dimension: Datadog.HostMapWidgetFormula.Dimension
        public var formula: String
        public var alias: String?
        public var numberFormat: Datadog.WidgetNumberFormat?

        public init(dimension: Datadog.HostMapWidgetFormula.Dimension, formula: String, alias: String? = nil, numberFormat: Datadog.WidgetNumberFormat? = nil) {
            self.dimension = dimension
            self.formula = formula
            self.alias = alias
            self.numberFormat = numberFormat
        }
    }
}

extension Datadog.HostMapWidgetFormula.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "node": .node
            case "fill": .fill
            case "size": .size
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .node: "node"
        case .fill: "fill"
        case .size: "size"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Datadog.HostMapWidgetFormula {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node
        case fill
        case size
        case group
        case other(String)
    }
}
