import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalRuleResponse: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.SecurityMonitoringRuleCase]?
        @Named("compatibleVersion")
        public var compatibleVersion: Int64?
        @Named("createdAt")
        public var createdAt: Int64?
        @Named("creationAuthorId")
        public var creationAuthorId: Int64?
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        @Named("defaultTags")
        public var defaultTags: [String]?
        @Named("deprecationDate")
        public var deprecationDate: Int64?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        @Named("hasExtendedTitle")
        public var hasExtendedTitle: Bool?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isDeleted")
        public var isDeleted: Bool?
        @Named("isEnabled")
        public var isEnabled: Bool?
        public var message: String?
        public var name: String?
        public var options: Datadog.SecurityMonitoringRuleOptions?
        public var queries: [Datadog.SecurityMonitoringSignalRuleResponseQuery]?
        public var tags: [String]?
        public var type: String?
        @Named("updateAuthorId")
        public var updateAuthorId: Int64?
        @Named("updatedAt")
        public var updatedAt: Int64?
        public var version: Int64?

        @inline(never)
        public init(
            cases: [Datadog.SecurityMonitoringRuleCase]? = nil,
            compatibleVersion: Int64? = nil,
            createdAt: Int64? = nil,
            creationAuthorId: Int64? = nil,
            customMessage: String? = nil,
            customName: String? = nil,
            defaultTags: [String]? = nil,
            deprecationDate: Int64? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            hasExtendedTitle: Bool? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            isDeleted: Bool? = nil,
            isEnabled: Bool? = nil,
            message: String? = nil,
            name: String? = nil,
            options: Datadog.SecurityMonitoringRuleOptions? = nil,
            queries: [Datadog.SecurityMonitoringSignalRuleResponseQuery]? = nil,
            tags: [String]? = nil,
            type: String? = nil,
            updateAuthorId: Int64? = nil,
            updatedAt: Int64? = nil,
            version: Int64? = nil
        ) {
            self.cases = cases
            self.compatibleVersion = compatibleVersion
            self.createdAt = createdAt
            self.creationAuthorId = creationAuthorId
            self.customMessage = customMessage
            self.customName = customName
            self.defaultTags = defaultTags
            self.deprecationDate = deprecationDate
            self.filters = filters
            self.hasExtendedTitle = hasExtendedTitle
            self.id = id
            self.isDefault = isDefault
            self.isDeleted = isDeleted
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.tags = tags
            self.type = type
            self.updateAuthorId = updateAuthorId
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}
