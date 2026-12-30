public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleAction: Hashable, Sendable, JSON.Coded {
        public var coredump: Datadog.CloudWorkloadSecurityAgentRuleActionCoreDump?
        public var disabled: Bool?
        public var filter: String?
        public var hash: Datadog.CloudWorkloadSecurityAgentRuleActionHash?
        public var kill: Datadog.CloudWorkloadSecurityAgentRuleKill?
        public var log: Datadog.CloudWorkloadSecurityAgentRuleActionLog?
        public var metadata: Datadog.CloudWorkloadSecurityAgentRuleActionMetadata?
        public var networkFilter: Datadog.CloudWorkloadSecurityAgentRuleActionNetworkFilter?
        public var set: Datadog.CloudWorkloadSecurityAgentRuleActionSet?

        public init(
            coredump: Datadog.CloudWorkloadSecurityAgentRuleActionCoreDump? = nil,
            disabled: Bool? = nil,
            filter: String? = nil,
            hash: Datadog.CloudWorkloadSecurityAgentRuleActionHash? = nil,
            kill: Datadog.CloudWorkloadSecurityAgentRuleKill? = nil,
            log: Datadog.CloudWorkloadSecurityAgentRuleActionLog? = nil,
            metadata: Datadog.CloudWorkloadSecurityAgentRuleActionMetadata? = nil,
            networkFilter: Datadog.CloudWorkloadSecurityAgentRuleActionNetworkFilter? = nil,
            set: Datadog.CloudWorkloadSecurityAgentRuleActionSet? = nil
        ) {
            self.coredump = coredump
            self.disabled = disabled
            self.filter = filter
            self.hash = hash
            self.kill = kill
            self.log = log
            self.metadata = metadata
            self.networkFilter = networkFilter
            self.set = set
        }
    }
}
