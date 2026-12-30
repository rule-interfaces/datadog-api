public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatMapWidgetXAxis: Hashable, Sendable, JSON.Coded {
        public var numBuckets: Int64?

        public init(numBuckets: Int64? = nil) {
            self.numBuckets = numBuckets
        }
    }
}
