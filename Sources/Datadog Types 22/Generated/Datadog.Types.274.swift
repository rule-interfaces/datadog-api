public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var alias: String?
        public var cellDisplayMode: Datadog.WidgetFormula.CellDisplayMode?
        public var cellDisplayModeOptions: Datadog.WidgetFormulaCellDisplayModeOptions?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var limit: Datadog.WidgetFormulaLimit?
        public var numberFormat: Datadog.WidgetNumberFormat?
        public var style: Datadog.WidgetFormulaStyle?

        public init(
            formula: String,
            alias: String? = nil,
            cellDisplayMode: Datadog.WidgetFormula.CellDisplayMode? = nil,
            cellDisplayModeOptions: Datadog.WidgetFormulaCellDisplayModeOptions? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            limit: Datadog.WidgetFormulaLimit? = nil,
            numberFormat: Datadog.WidgetNumberFormat? = nil,
            style: Datadog.WidgetFormulaStyle? = nil
        ) {
            self.formula = formula
            self.alias = alias
            self.cellDisplayMode = cellDisplayMode
            self.cellDisplayModeOptions = cellDisplayModeOptions
            self.conditionalFormats = conditionalFormats
            self.limit = limit
            self.numberFormat = numberFormat
            self.style = style
        }
    }
}

extension Datadog.WidgetFormula.CellDisplayMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "bar": .bar
            case "trend": .trend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .bar: "bar"
        case .trend: "trend"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetFormula {
    public enum CellDisplayMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case bar
        case trend
        case other(String)
    }
}
