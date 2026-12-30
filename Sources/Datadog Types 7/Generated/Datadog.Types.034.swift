public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.SecurityIaCCustomRuleUpdateAttributes.Category?
        public var cweId: String?
        public var description: String?
        public var isPublished: Bool?
        public var name: String?
        public var platform: Datadog.SecurityIaCCustomRuleUpdateAttributes.Platform?
        public var provider: String?
        public var regoQuery: String?
        public var sampleFile: String?
        public var severity: Datadog.SecurityIaCCustomRuleUpdateAttributes.Severity?

        public init(
            category: Datadog.SecurityIaCCustomRuleUpdateAttributes.Category? = nil,
            cweId: String? = nil,
            description: String? = nil,
            isPublished: Bool? = nil,
            name: String? = nil,
            platform: Datadog.SecurityIaCCustomRuleUpdateAttributes.Platform? = nil,
            provider: String? = nil,
            regoQuery: String? = nil,
            sampleFile: String? = nil,
            severity: Datadog.SecurityIaCCustomRuleUpdateAttributes.Severity? = nil
        ) {
            self.category = category
            self.cweId = cweId
            self.description = description
            self.isPublished = isPublished
            self.name = name
            self.platform = platform
            self.provider = provider
            self.regoQuery = regoQuery
            self.sampleFile = sampleFile
            self.severity = severity
        }
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_control": .accessControl
            case "availability": .availability
            case "backup": .backup
            case "best_practices": .bestPractices
            case "bill_of_materials": .billOfMaterials
            case "build_process": .buildProcess
            case "encryption": .encryption
            case "insecure_configurations": .insecureConfigurations
            case "insecure_defaults": .insecureDefaults
            case "least_privilege": .leastPrivilege
            case "networking_and_firewall": .networkingAndFirewall
            case "observability": .observability
            case "resource_management": .resourceManagement
            case "secret_management": .secretManagement
            case "structure_and_semantics": .structureAndSemantics
            case "supply_chain": .supplyChain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessControl: "access_control"
        case .availability: "availability"
        case .backup: "backup"
        case .bestPractices: "best_practices"
        case .billOfMaterials: "bill_of_materials"
        case .buildProcess: "build_process"
        case .encryption: "encryption"
        case .insecureConfigurations: "insecure_configurations"
        case .insecureDefaults: "insecure_defaults"
        case .leastPrivilege: "least_privilege"
        case .networkingAndFirewall: "networking_and_firewall"
        case .observability: "observability"
        case .resourceManagement: "resource_management"
        case .secretManagement: "secret_management"
        case .structureAndSemantics: "structure_and_semantics"
        case .supplyChain: "supply_chain"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateAttributes.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ansible": .ansible
            case "cicd": .cicd
            case "cloudformation": .cloudformation
            case "docker_compose": .dockerCompose
            case "dockerfile": .dockerfile
            case "kubernetes": .kubernetes
            case "terraform": .terraform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ansible: "ansible"
        case .cicd: "cicd"
        case .cloudformation: "cloudformation"
        case .dockerCompose: "docker_compose"
        case .dockerfile: "dockerfile"
        case .kubernetes: "kubernetes"
        case .terraform: "terraform"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateAttributes.Severity {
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

extension Datadog.SecurityIaCCustomRuleUpdateAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessControl
        case availability
        case backup
        case bestPractices
        case billOfMaterials
        case buildProcess
        case encryption
        case insecureConfigurations
        case insecureDefaults
        case leastPrivilege
        case networkingAndFirewall
        case observability
        case resourceManagement
        case secretManagement
        case structureAndSemantics
        case supplyChain
        case other(String)
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateAttributes {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ansible
        case cicd
        case cloudformation
        case dockerCompose
        case dockerfile
        case kubernetes
        case terraform
        case other(String)
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}
