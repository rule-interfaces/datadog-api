public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDistinctVolumeAttributes: Hashable, Sendable, JSON.Coded {
        public var distinctVolume: Int64?

        public init(distinctVolume: Int64? = nil) {
            self.distinctVolume = distinctVolume
        }
    }
}
