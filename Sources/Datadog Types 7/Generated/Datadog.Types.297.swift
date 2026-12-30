public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateBucketValueTimeseriesPoint: Hashable, Sendable, JSON.Coded {
        public var time: String?
        public var value: Double?

        public init(time: String? = nil, value: Double? = nil) {
            self.time = time
            self.value = value
        }
    }
}
