public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionHash: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var maxFileSize: Int64?

        public init(field: String? = nil, maxFileSize: Int64? = nil) {
            self.field = field
            self.maxFileSize = maxFileSize
        }
    }
}
