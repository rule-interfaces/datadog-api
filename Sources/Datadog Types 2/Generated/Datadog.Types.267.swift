public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionNetworkFilter: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var policy: String?
        public var scope: String?

        public init(filter: String? = nil, policy: String? = nil, scope: String? = nil) {
            self.filter = filter
            self.policy = policy
            self.scope = scope
        }
    }
}
