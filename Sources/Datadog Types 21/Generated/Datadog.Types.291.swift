public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridWidgetFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var alias: String?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var limit: Datadog.WidgetFormulaLimit?
        public var numberFormat: Datadog.WidgetNumberFormat?
        public var style: Datadog.WidgetFormulaStyle?

        public init(
            formula: String,
            alias: String? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            limit: Datadog.WidgetFormulaLimit? = nil,
            numberFormat: Datadog.WidgetNumberFormat? = nil,
            style: Datadog.WidgetFormulaStyle? = nil
        ) {
            self.formula = formula
            self.alias = alias
            self.conditionalFormats = conditionalFormats
            self.limit = limit
            self.numberFormat = numberFormat
            self.style = style
        }
    }
}
