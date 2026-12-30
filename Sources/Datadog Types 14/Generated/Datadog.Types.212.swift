import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleBasedViewRule: Hashable, Sendable, JSON.Coded {
        public var complianceFrameworks: [Datadog.RuleBasedViewComplianceFramework]
        public var enabled: Bool
        public var id: String
        public var name: String
        @Named("resourceAttributes")
        public var resourceAttributes: [String]
        @Named("resourceCategory")
        public var resourceCategory: String
        @Named("resourceType")
        public var resourceType: String
        public var stats: Datadog.RuleBasedViewRuleStats
        public var status: String
        public var tags: [String]
        public var type: Datadog.RuleBasedViewRule.TypeValue

        public init(
            complianceFrameworks: [Datadog.RuleBasedViewComplianceFramework],
            enabled: Bool,
            id: String,
            name: String,
            resourceAttributes: [String],
            resourceCategory: String,
            resourceType: String,
            stats: Datadog.RuleBasedViewRuleStats,
            status: String,
            tags: [String],
            type: Datadog.RuleBasedViewRule.TypeValue
        ) {
            self.complianceFrameworks = complianceFrameworks
            self.enabled = enabled
            self.id = id
            self.name = name
            self.resourceAttributes = resourceAttributes
            self.resourceCategory = resourceCategory
            self.resourceType = resourceType
            self.stats = stats
            self.status = status
            self.tags = tags
            self.type = type
        }
    }
}

extension Datadog.RuleBasedViewRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud_configuration": .cloudConfiguration
            case "infrastructure_configuration": .infrastructureConfiguration
            case "api_security": .apiSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudConfiguration: "cloud_configuration"
        case .infrastructureConfiguration: "infrastructure_configuration"
        case .apiSecurity: "api_security"
        case .other(let value): value
        }
    }
}

extension Datadog.RuleBasedViewRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudConfiguration
        case infrastructureConfiguration
        case apiSecurity
        case other(String)
    }
}
