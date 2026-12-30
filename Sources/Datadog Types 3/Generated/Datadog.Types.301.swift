public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetInfrastructureStyle: Hashable, Sendable, JSON.Coded {
        public var fillMax: Double?
        public var fillMin: Double?
        public var palette: String?
        public var paletteFlip: Bool?

        public init(fillMax: Double? = nil, fillMin: Double? = nil, palette: String? = nil, paletteFlip: Bool? = nil) {
            self.fillMax = fillMax
            self.fillMin = fillMin
            self.palette = palette
            self.paletteFlip = paletteFlip
        }
    }
}
