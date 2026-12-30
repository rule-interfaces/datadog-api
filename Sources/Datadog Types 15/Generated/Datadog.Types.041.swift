public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedWaterfallRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AggregatedWaterfallRequestAttributes
        public let type: Datadog.AggregatedWaterfallRequestData.TypeValue

        public init(attributes: Datadog.AggregatedWaterfallRequestAttributes) {
            self.attributes = attributes
            self.type = .aggregatedWaterfall
        }

        private init(attributes: Datadog.AggregatedWaterfallRequestAttributes, type: Datadog.AggregatedWaterfallRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AggregatedWaterfallRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AggregatedWaterfallRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedWaterfall = "aggregated_waterfall"
    }
}
