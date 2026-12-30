public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationMaximumDeviation: Hashable, Sendable, JSON.Coded {
        public var deltaFromBoundary: Double
        public var timestamp: Int64
        public var value: Double

        public init(deltaFromBoundary: Double, timestamp: Int64, value: Double) {
            self.deltaFromBoundary = deltaFromBoundary
            self.timestamp = timestamp
            self.value = value
        }
    }
}
