import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StegadographyWidgetAttributes: Hashable, Sendable, JSON.Coded {
        public var locationx: Int64
        public var locationy: Int64
        @Named("rawData")
        public var rawData: String
        public var watermark: String

        public init(locationx: Int64, locationy: Int64, rawData: String, watermark: String) {
            self.locationx = locationx
            self.locationy = locationy
            self.rawData = rawData
            self.watermark = watermark
        }
    }
}
