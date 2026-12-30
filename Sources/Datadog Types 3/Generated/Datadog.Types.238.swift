public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeomapWidgetDefinitionStyle: Hashable, Sendable, JSON.Coded {
        public var palette: String
        public var paletteFlip: Bool

        public init(palette: String, paletteFlip: Bool) {
            self.palette = palette
            self.paletteFlip = paletteFlip
        }
    }
}
