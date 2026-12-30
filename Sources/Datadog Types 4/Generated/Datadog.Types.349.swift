public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LongTaskMetricStats: Hashable, Sendable, JSON.Coded {
        public var average: Double
        public var max: Double
        public var min: Double

        public init(average: Double, max: Double, min: Double) {
            self.average = average
            self.max = max
            self.min = min
        }
    }
}
