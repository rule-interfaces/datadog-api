import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityRiskScoreAttributes: Hashable, Sendable, JSON.Coded {
        @Named("accountIds")
        public var accountIds: [String]
        @Named("configRisks")
        public var configRisks: Datadog.SecurityEntityConfigRisks
        @Named("entityMetadata")
        public var entityMetadata: Datadog.SecurityEntityMetadata
        @Named("entityProviders")
        public var entityProviders: [String]
        @Named("entitySubTypes")
        public var entitySubTypes: [String]
        @Named("firstDetected")
        public var firstDetected: Int64
        @Named("lastActivityTitle")
        public var lastActivityTitle: String
        @Named("lastDetected")
        public var lastDetected: Int64
        @Named("riskScore")
        public var riskScore: Double
        @Named("riskScoreEvolution")
        public var riskScoreEvolution: Double
        public var severity: Datadog.SecurityEntityRiskScoreAttributes.Severity
        @Named("signalsDetected")
        public var signalsDetected: Int64
        @Named("baseRiskScore")
        public var baseRiskScore: Double?
        @Named("childEntityCount")
        public var childEntityCount: Int64?
        @Named("entityName")
        public var entityName: String?
        @Named("entityRoles")
        public var entityRoles: [String]?
        @Named("entityType")
        public var entityType: String?
        @Named("entityTypes")
        public var entityTypes: [String]?
        @Named("identityAttributes")
        public var identityAttributes: Datadog.SecurityEntityIdentityAttributes?
        @Named("resolvedEntityID")
        public var resolvedEntityId: String?
        @Named("resolvedEntityName")
        public var resolvedEntityName: String?
        @Named("topContributorNames")
        public var topContributorNames: [String]?
        @Named("topContributorScores")
        public var topContributorScores: [Double]?

        public init(
            accountIds: [String],
            configRisks: Datadog.SecurityEntityConfigRisks,
            entityMetadata: Datadog.SecurityEntityMetadata,
            entityProviders: [String],
            entitySubTypes: [String],
            firstDetected: Int64,
            lastActivityTitle: String,
            lastDetected: Int64,
            riskScore: Double,
            riskScoreEvolution: Double,
            severity: Datadog.SecurityEntityRiskScoreAttributes.Severity,
            signalsDetected: Int64,
            baseRiskScore: Double? = nil,
            childEntityCount: Int64? = nil,
            entityName: String? = nil,
            entityRoles: [String]? = nil,
            entityType: String? = nil,
            entityTypes: [String]? = nil,
            identityAttributes: Datadog.SecurityEntityIdentityAttributes? = nil,
            resolvedEntityId: String? = nil,
            resolvedEntityName: String? = nil,
            topContributorNames: [String]? = nil,
            topContributorScores: [Double]? = nil
        ) {
            self.accountIds = accountIds
            self.configRisks = configRisks
            self.entityMetadata = entityMetadata
            self.entityProviders = entityProviders
            self.entitySubTypes = entitySubTypes
            self.firstDetected = firstDetected
            self.lastActivityTitle = lastActivityTitle
            self.lastDetected = lastDetected
            self.riskScore = riskScore
            self.riskScoreEvolution = riskScoreEvolution
            self.severity = severity
            self.signalsDetected = signalsDetected
            self.baseRiskScore = baseRiskScore
            self.childEntityCount = childEntityCount
            self.entityName = entityName
            self.entityRoles = entityRoles
            self.entityType = entityType
            self.entityTypes = entityTypes
            self.identityAttributes = identityAttributes
            self.resolvedEntityId = resolvedEntityId
            self.resolvedEntityName = resolvedEntityName
            self.topContributorNames = topContributorNames
            self.topContributorScores = topContributorScores
        }
    }
}

extension Datadog.SecurityEntityRiskScoreAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityEntityRiskScoreAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}
