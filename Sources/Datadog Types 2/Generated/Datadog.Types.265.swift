public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionLog: Hashable, Sendable, JSON.Coded {
        public var level: String?
        public var message: String?

        public init(level: String? = nil, message: String? = nil) {
            self.level = level
            self.message = message
        }
    }
}
