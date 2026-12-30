public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultOCSPUpdates: Hashable, Sendable, JSON.Coded {
        public var nextUpdate: Int64?
        public var producedAt: Int64?
        public var thisUpdate: Int64?

        public init(nextUpdate: Int64? = nil, producedAt: Int64? = nil, thisUpdate: Int64? = nil) {
            self.nextUpdate = nextUpdate
            self.producedAt = producedAt
            self.thisUpdate = thisUpdate
        }
    }
}
