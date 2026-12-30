public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var actions: [Datadog.CloudWorkloadSecurityAgentRuleAction]?
        public var agentVersion: String?
        public var description: String?
        public var disabled: [String]?
        public var enabled: Bool?
        public var expression: String?
        public var monitoring: [String]?
        public var policyId: String?
        public var productTags: [String]?
        public var silent: Bool?

        public init(
            actions: [Datadog.CloudWorkloadSecurityAgentRuleAction]? = nil,
            agentVersion: String? = nil,
            description: String? = nil,
            disabled: [String]? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            monitoring: [String]? = nil,
            policyId: String? = nil,
            productTags: [String]? = nil,
            silent: Bool? = nil
        ) {
            self.actions = actions
            self.agentVersion = agentVersion
            self.description = description
            self.disabled = disabled
            self.enabled = enabled
            self.expression = expression
            self.monitoring = monitoring
            self.policyId = policyId
            self.productTags = productTags
            self.silent = silent
        }
    }
}
