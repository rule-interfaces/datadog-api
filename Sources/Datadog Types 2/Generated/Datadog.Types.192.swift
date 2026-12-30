public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileUsageChargePeriod: Hashable, Sendable, JSON.Coded {
        public var end: Double?
        public var start: Double?

        public init(end: Double? = nil, start: Double? = nil) {
            self.end = end
            self.start = start
        }
    }
}
