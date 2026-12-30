public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionHistoryMeta: Hashable, Sendable, JSON.Coded {
        public var nextLastVersionNumber: Int64?
        public var retentionPeriodInDays: Int64?

        public init(nextLastVersionNumber: Int64? = nil, retentionPeriodInDays: Int64? = nil) {
            self.nextLastVersionNumber = nextLastVersionNumber
            self.retentionPeriodInDays = retentionPeriodInDays
        }
    }
}
