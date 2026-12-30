public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScatterplotWidgetFormula: Hashable, Sendable, JSON.Coded {
        public var dimension: Datadog.ScatterplotWidgetFormula.Dimension
        public var formula: String
        public var alias: String?

        public init(dimension: Datadog.ScatterplotWidgetFormula.Dimension, formula: String, alias: String? = nil) {
            self.dimension = dimension
            self.formula = formula
            self.alias = alias
        }
    }
}

extension Datadog.ScatterplotWidgetFormula.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x": .x
            case "y": .y
            case "radius": .radius
            case "color": .color
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x: "x"
        case .y: "y"
        case .radius: "radius"
        case .color: "color"
        case .other(let value): value
        }
    }
}

extension Datadog.ScatterplotWidgetFormula {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x
        case y
        case radius
        case color
        case other(String)
    }
}
