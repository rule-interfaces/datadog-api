public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagCardinalityAttributes: Hashable, Sendable, JSON.Coded {
        public var cardinalityDelta: Int64?

        public init(cardinalityDelta: Int64? = nil) {
            self.cardinalityDelta = cardinalityDelta
        }
    }
}
