import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyAttributes: Hashable, Sendable, JSON.Coded {
        @Named("blockingRulesCount")
        public var blockingRulesCount: Int32?
        @Named("contentPackUpdateAvailable")
        public var contentPackUpdateAvailable: Bool?
        @Named("datadogManaged")
        public var datadogManaged: Bool?
        public var description: String?
        @Named("disabledRulesCount")
        public var disabledRulesCount: Int32?
        public var enabled: Bool?
        @Named("hostTags")
        public var hostTags: [String]?
        @Named("hostTagsLists")
        public var hostTagsLists: [[String]]?
        @Named("monitoringRulesCount")
        public var monitoringRulesCount: Int32?
        public var name: String?
        public var pinned: Bool?
        @Named("policyType")
        public var policyType: String?
        @Named("policyVersion")
        public var policyVersion: String?
        public var priority: Int64?
        @Named("ruleCount")
        public var ruleCount: Int32?
        @Named("sourceDefaultPolicyId")
        public var sourceDefaultPolicyId: String?
        @Named("updateDate")
        public var updateDate: Int64?
        @Named("updatedAt")
        public var updatedAt: Int64?
        public var updater: Datadog.CloudWorkloadSecurityAgentPolicyUpdaterAttributes?
        public var versions: [Datadog.CloudWorkloadSecurityAgentPolicyVersion]?

        public init(
            blockingRulesCount: Int32? = nil,
            contentPackUpdateAvailable: Bool? = nil,
            datadogManaged: Bool? = nil,
            description: String? = nil,
            disabledRulesCount: Int32? = nil,
            enabled: Bool? = nil,
            hostTags: [String]? = nil,
            hostTagsLists: [[String]]? = nil,
            monitoringRulesCount: Int32? = nil,
            name: String? = nil,
            pinned: Bool? = nil,
            policyType: String? = nil,
            policyVersion: String? = nil,
            priority: Int64? = nil,
            ruleCount: Int32? = nil,
            sourceDefaultPolicyId: String? = nil,
            updateDate: Int64? = nil,
            updatedAt: Int64? = nil,
            updater: Datadog.CloudWorkloadSecurityAgentPolicyUpdaterAttributes? = nil,
            versions: [Datadog.CloudWorkloadSecurityAgentPolicyVersion]? = nil
        ) {
            self.blockingRulesCount = blockingRulesCount
            self.contentPackUpdateAvailable = contentPackUpdateAvailable
            self.datadogManaged = datadogManaged
            self.description = description
            self.disabledRulesCount = disabledRulesCount
            self.enabled = enabled
            self.hostTags = hostTags
            self.hostTagsLists = hostTagsLists
            self.monitoringRulesCount = monitoringRulesCount
            self.name = name
            self.pinned = pinned
            self.policyType = policyType
            self.policyVersion = policyVersion
            self.priority = priority
            self.ruleCount = ruleCount
            self.sourceDefaultPolicyId = sourceDefaultPolicyId
            self.updateDate = updateDate
            self.updatedAt = updatedAt
            self.updater = updater
            self.versions = versions
        }
    }
}
