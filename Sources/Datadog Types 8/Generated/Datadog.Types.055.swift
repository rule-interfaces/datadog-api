public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestOptionsRetry: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var interval: Double?

        public init(count: Int64? = nil, interval: Double? = nil) {
            self.count = count
            self.interval = interval
        }
    }
}
