public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleBasedViewRuleStats: Hashable, Sendable, JSON.Coded {
        public var fail: Int64
        public var muted: Int64
        public var pass: Int64

        public init(fail: Int64, muted: Int64, pass: Int64) {
            self.fail = fail
            self.muted = muted
            self.pass = pass
        }
    }
}
