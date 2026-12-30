public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityIaCCustomRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.SecurityIaCCustomRuleAttributes.Category
        public var createdAt: Int64
        public var createdById: String
        public var description: String
        public var isPublished: Bool
        public var modifiedAt: Int64
        public var modifiedById: String
        public var name: String
        public var platform: Datadog.SecurityIaCCustomRuleAttributes.Platform
        public var regoQuery: String
        public var severity: Datadog.SecurityIaCCustomRuleAttributes.Severity
        public var version: Int64
        public var cweId: String?
        public var provider: String?
        public var sampleFile: String?

        public init(
            category: Datadog.SecurityIaCCustomRuleAttributes.Category,
            createdAt: Int64,
            createdById: String,
            description: String,
            isPublished: Bool,
            modifiedAt: Int64,
            modifiedById: String,
            name: String,
            platform: Datadog.SecurityIaCCustomRuleAttributes.Platform,
            regoQuery: String,
            severity: Datadog.SecurityIaCCustomRuleAttributes.Severity,
            version: Int64,
            cweId: String? = nil,
            provider: String? = nil,
            sampleFile: String? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.createdById = createdById
            self.description = description
            self.isPublished = isPublished
            self.modifiedAt = modifiedAt
            self.modifiedById = modifiedById
            self.name = name
            self.platform = platform
            self.regoQuery = regoQuery
            self.severity = severity
            self.version = version
            self.cweId = cweId
            self.provider = provider
            self.sampleFile = sampleFile
        }
    }
}

extension Datadog.SecurityIaCCustomRuleAttributes.Category {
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

extension Datadog.SecurityIaCCustomRuleAttributes.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ansible": .ansible
            case "azure_resource_manager": .azureResourceManager
            case "buildah": .buildah
            case "cicd": .cicd
            case "cloudformation": .cloudformation
            case "common": .common
            case "crossplane": .crossplane
            case "docker_compose": .dockerCompose
            case "dockerfile": .dockerfile
            case "google_deployment_manager": .googleDeploymentManager
            case "grpc": .grpc
            case "knative": .knative
            case "kubernetes": .kubernetes
            case "openapi": .openapi
            case "pulumi": .pulumi
            case "serverless_fw": .serverlessFw
            case "terraform": .terraform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ansible: "ansible"
        case .azureResourceManager: "azure_resource_manager"
        case .buildah: "buildah"
        case .cicd: "cicd"
        case .cloudformation: "cloudformation"
        case .common: "common"
        case .crossplane: "crossplane"
        case .dockerCompose: "docker_compose"
        case .dockerfile: "dockerfile"
        case .googleDeploymentManager: "google_deployment_manager"
        case .grpc: "grpc"
        case .knative: "knative"
        case .kubernetes: "kubernetes"
        case .openapi: "openapi"
        case .pulumi: "pulumi"
        case .serverlessFw: "serverless_fw"
        case .terraform: "terraform"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityIaCCustomRuleAttributes.Severity {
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

extension Datadog.SecurityIaCCustomRuleAttributes {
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

extension Datadog.SecurityIaCCustomRuleAttributes {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ansible
        case azureResourceManager
        case buildah
        case cicd
        case cloudformation
        case common
        case crossplane
        case dockerCompose
        case dockerfile
        case googleDeploymentManager
        case grpc
        case knative
        case kubernetes
        case openapi
        case pulumi
        case serverlessFw
        case terraform
        case other(String)
    }
}

extension Datadog.SecurityIaCCustomRuleAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}
