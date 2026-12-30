import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var actions: [Datadog.CloudWorkloadSecurityAgentRuleAction]?
        @Named("agentConstraint")
        public var agentConstraint: String?
        public var agentVersion: String?
        public var category: String?
        @Named("creationAuthorUuId")
        public var creationAuthorUuId: String?
        @Named("creationDate")
        public var creationDate: Int64?
        public var creator: Datadog.CloudWorkloadSecurityAgentRuleCreatorAttributes?
        @Named("defaultRule")
        public var defaultRule: Bool?
        public var description: String?
        public var disabled: [String]?
        public var enabled: Bool?
        public var every: Int64?
        public var expression: String?
        public var filters: [String]?
        public var groupId: String?
        public var monitoring: [String]?
        public var name: String?
        public var productTags: [String]?
        public var silent: Bool?
        @Named("updateAuthorUuId")
        public var updateAuthorUuId: String?
        @Named("updateDate")
        public var updateDate: Int64?
        @Named("updatedAt")
        public var updatedAt: Int64?
        public var updater: Datadog.CloudWorkloadSecurityAgentRuleUpdaterAttributes?
        public var version: Int64?

        public init(
            actions: [Datadog.CloudWorkloadSecurityAgentRuleAction]? = nil,
            agentConstraint: String? = nil,
            agentVersion: String? = nil,
            category: String? = nil,
            creationAuthorUuId: String? = nil,
            creationDate: Int64? = nil,
            creator: Datadog.CloudWorkloadSecurityAgentRuleCreatorAttributes? = nil,
            defaultRule: Bool? = nil,
            description: String? = nil,
            disabled: [String]? = nil,
            enabled: Bool? = nil,
            every: Int64? = nil,
            expression: String? = nil,
            filters: [String]? = nil,
            groupId: String? = nil,
            monitoring: [String]? = nil,
            name: String? = nil,
            productTags: [String]? = nil,
            silent: Bool? = nil,
            updateAuthorUuId: String? = nil,
            updateDate: Int64? = nil,
            updatedAt: Int64? = nil,
            updater: Datadog.CloudWorkloadSecurityAgentRuleUpdaterAttributes? = nil,
            version: Int64? = nil
        ) {
            self.actions = actions
            self.agentConstraint = agentConstraint
            self.agentVersion = agentVersion
            self.category = category
            self.creationAuthorUuId = creationAuthorUuId
            self.creationDate = creationDate
            self.creator = creator
            self.defaultRule = defaultRule
            self.description = description
            self.disabled = disabled
            self.enabled = enabled
            self.every = every
            self.expression = expression
            self.filters = filters
            self.groupId = groupId
            self.monitoring = monitoring
            self.name = name
            self.productTags = productTags
            self.silent = silent
            self.updateAuthorUuId = updateAuthorUuId
            self.updateDate = updateDate
            self.updatedAt = updatedAt
            self.updater = updater
            self.version = version
        }
    }
}
