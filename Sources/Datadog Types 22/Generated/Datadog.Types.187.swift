import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringStandardRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("calculatedFields")
        public var calculatedFields: [Datadog.CalculatedField]?
        public var cases: [Datadog.SecurityMonitoringRuleCase]?
        @Named("compatibleVersion")
        public var compatibleVersion: Int64?
        @Named("complianceSignalOptions")
        public var complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions?
        @Named("createdAt")
        public var createdAt: Int64?
        @Named("creationAuthorId")
        public var creationAuthorId: Int64?
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        @Named("defaultRuleId")
        public var defaultRuleId: String?
        @Named("defaultTags")
        public var defaultTags: [String]?
        public var dependencies: [String]?
        @Named("deprecationDate")
        public var deprecationDate: Int64?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        @Named("findingType")
        public var findingType: String?
        @Named("groupSignalsBy")
        public var groupSignalsBy: [String]?
        @Named("hasExtendedTitle")
        public var hasExtendedTitle: Bool?
        public var id: String?
        @Named("isBitsSecurityAnalystEnabled")
        public var isBitsSecurityAnalystEnabled: Bool?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isDeleted")
        public var isDeleted: Bool?
        @Named("isEnabled")
        public var isEnabled: Bool?
        public var message: String?
        public var name: String?
        public var options: Datadog.SecurityMonitoringRuleOptions?
        public var queries: [Datadog.SecurityMonitoringStandardRuleQuery]?
        @Named("referenceTables")
        public var referenceTables: [Datadog.SecurityMonitoringReferenceTable]?
        @Named("schedulingOptions")
        public var schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions?
        public var tags: [String]?
        @Named("thirdPartyCases")
        public var thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCase]?
        public var type: Datadog.SecurityMonitoringStandardRuleResponse.TypeValue?
        @Named("updateAuthorId")
        public var updateAuthorId: Int64?
        @Named("updatedAt")
        public var updatedAt: Int64?
        public var version: Int64?

        @inline(never)
        public init(
            calculatedFields: [Datadog.CalculatedField]? = nil,
            cases: [Datadog.SecurityMonitoringRuleCase]? = nil,
            compatibleVersion: Int64? = nil,
            complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions? = nil,
            createdAt: Int64? = nil,
            creationAuthorId: Int64? = nil,
            customMessage: String? = nil,
            customName: String? = nil,
            defaultRuleId: String? = nil,
            defaultTags: [String]? = nil,
            dependencies: [String]? = nil,
            deprecationDate: Int64? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            findingType: String? = nil,
            groupSignalsBy: [String]? = nil,
            hasExtendedTitle: Bool? = nil,
            id: String? = nil,
            isBitsSecurityAnalystEnabled: Bool? = nil,
            isDefault: Bool? = nil,
            isDeleted: Bool? = nil,
            isEnabled: Bool? = nil,
            message: String? = nil,
            name: String? = nil,
            options: Datadog.SecurityMonitoringRuleOptions? = nil,
            queries: [Datadog.SecurityMonitoringStandardRuleQuery]? = nil,
            referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
            schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions? = nil,
            tags: [String]? = nil,
            thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCase]? = nil,
            type: Datadog.SecurityMonitoringStandardRuleResponse.TypeValue? = nil,
            updateAuthorId: Int64? = nil,
            updatedAt: Int64? = nil,
            version: Int64? = nil
        ) {
            self.calculatedFields = calculatedFields
            self.cases = cases
            self.compatibleVersion = compatibleVersion
            self.complianceSignalOptions = complianceSignalOptions
            self.createdAt = createdAt
            self.creationAuthorId = creationAuthorId
            self.customMessage = customMessage
            self.customName = customName
            self.defaultRuleId = defaultRuleId
            self.defaultTags = defaultTags
            self.dependencies = dependencies
            self.deprecationDate = deprecationDate
            self.filters = filters
            self.findingType = findingType
            self.groupSignalsBy = groupSignalsBy
            self.hasExtendedTitle = hasExtendedTitle
            self.id = id
            self.isBitsSecurityAnalystEnabled = isBitsSecurityAnalystEnabled
            self.isDefault = isDefault
            self.isDeleted = isDeleted
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.referenceTables = referenceTables
            self.schedulingOptions = schedulingOptions
            self.tags = tags
            self.thirdPartyCases = thirdPartyCases
            self.type = type
            self.updateAuthorId = updateAuthorId
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Datadog.SecurityMonitoringStandardRuleResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log_detection": .logDetection
            case "infrastructure_configuration": .infrastructureConfiguration
            case "workload_security": .workloadSecurity
            case "cloud_configuration": .cloudConfiguration
            case "application_security": .applicationSecurity
            case "api_security": .apiSecurity
            case "workload_activity": .workloadActivity
            case "workload_hardening": .workloadHardening
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logDetection: "log_detection"
        case .infrastructureConfiguration: "infrastructure_configuration"
        case .workloadSecurity: "workload_security"
        case .cloudConfiguration: "cloud_configuration"
        case .applicationSecurity: "application_security"
        case .apiSecurity: "api_security"
        case .workloadActivity: "workload_activity"
        case .workloadHardening: "workload_hardening"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringStandardRuleResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logDetection
        case infrastructureConfiguration
        case workloadSecurity
        case cloudConfiguration
        case applicationSecurity
        case apiSecurity
        case workloadActivity
        case workloadHardening
        case other(String)
    }
}
