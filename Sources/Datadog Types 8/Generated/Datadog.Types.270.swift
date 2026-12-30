public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetstatsHops: Hashable, Sendable, JSON.Coded {
        public var avg: Double?
        public var max: Int64?
        public var min: Int64?

        public init(avg: Double? = nil, max: Int64? = nil, min: Int64? = nil) {
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}
