public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionAttributes: Hashable, Sendable, JSON.Coded {
        public var creationDate: Int64?
        public var creator: Datadog.SecurityMonitoringUser?
        public var dataExclusionQuery: String?
        public var description: String?
        public var editable: Bool?
        public var enabled: Bool?
        public var expirationDate: Int64?
        public var name: String?
        public var ruleQuery: String?
        public var startDate: Int64?
        public var suppressionQuery: String?
        public var tags: [String]?
        public var updateDate: Int64?
        public var updater: Datadog.SecurityMonitoringUser?
        public var version: Int32?

        public init(
            creationDate: Int64? = nil,
            creator: Datadog.SecurityMonitoringUser? = nil,
            dataExclusionQuery: String? = nil,
            description: String? = nil,
            editable: Bool? = nil,
            enabled: Bool? = nil,
            expirationDate: Int64? = nil,
            name: String? = nil,
            ruleQuery: String? = nil,
            startDate: Int64? = nil,
            suppressionQuery: String? = nil,
            tags: [String]? = nil,
            updateDate: Int64? = nil,
            updater: Datadog.SecurityMonitoringUser? = nil,
            version: Int32? = nil
        ) {
            self.creationDate = creationDate
            self.creator = creator
            self.dataExclusionQuery = dataExclusionQuery
            self.description = description
            self.editable = editable
            self.enabled = enabled
            self.expirationDate = expirationDate
            self.name = name
            self.ruleQuery = ruleQuery
            self.startDate = startDate
            self.suppressionQuery = suppressionQuery
            self.tags = tags
            self.updateDate = updateDate
            self.updater = updater
            self.version = version
        }
    }
}
