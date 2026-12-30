public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetFormulaStyle: Hashable, Sendable, JSON.Coded {
        public var palette: String?
        public var paletteIndex: Int64?

        public init(palette: String? = nil, paletteIndex: Int64? = nil) {
            self.palette = palette
            self.paletteIndex = paletteIndex
        }
    }
}
