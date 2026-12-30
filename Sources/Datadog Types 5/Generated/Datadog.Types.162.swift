public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabMetricStatRange: Hashable, Sendable, JSON.Coded {
        public var max: Double
        public var min: Double
        public var stat: String

        public init(max: Double, min: Double, stat: String) {
            self.max = max
            self.min = min
            self.stat = stat
        }
    }
}
