public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetworkLatency: Hashable, Sendable, JSON.Coded {
        public var avg: Double?
        public var max: Double?
        public var min: Double?

        public init(avg: Double? = nil, max: Double? = nil, min: Double? = nil) {
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}
