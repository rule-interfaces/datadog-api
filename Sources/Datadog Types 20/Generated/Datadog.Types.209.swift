public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedWaterfallResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AggregatedWaterfallResponseAttributes
        public var id: String
        public let type: Datadog.AggregatedWaterfallResponseData.TypeValue

        public init(attributes: Datadog.AggregatedWaterfallResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .aggregatedWaterfall
        }

        private init(attributes: Datadog.AggregatedWaterfallResponseAttributes, id: String, type: Datadog.AggregatedWaterfallResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AggregatedWaterfallResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AggregatedWaterfallResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedWaterfall = "aggregated_waterfall"
    }
}
