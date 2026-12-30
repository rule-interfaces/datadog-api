public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetDefinitionStyle: Hashable, Sendable, JSON.Coded {
        public var fillMax: String?
        public var fillMin: String?
        public var palette: String?
        public var paletteFlip: Bool?

        public init(fillMax: String? = nil, fillMin: String? = nil, palette: String? = nil, paletteFlip: Bool? = nil) {
            self.fillMax = fillMax
            self.fillMin = fillMin
            self.palette = palette
            self.paletteFlip = paletteFlip
        }
    }
}
