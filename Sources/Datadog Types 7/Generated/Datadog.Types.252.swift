public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansGroupByHistogram: Hashable, Sendable, JSON.Coded {
        public var interval: Double
        public var max: Double
        public var min: Double

        public init(interval: Double, max: Double, min: Double) {
            self.interval = interval
            self.max = max
            self.min = min
        }
    }
}
