public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var cloudProvider: Datadog.CsmAgentlessHostAttributes.CloudProvider
        public var hasPostureManagement: Bool
        public var hasVulnerabilityScanning: Bool
        public var resourceType: Datadog.CsmAgentlessHostAttributes.ResourceType

        public init(
            accountId: String,
            cloudProvider: Datadog.CsmAgentlessHostAttributes.CloudProvider,
            hasPostureManagement: Bool,
            hasVulnerabilityScanning: Bool,
            resourceType: Datadog.CsmAgentlessHostAttributes.ResourceType
        ) {
            self.accountId = accountId
            self.cloudProvider = cloudProvider
            self.hasPostureManagement = hasPostureManagement
            self.hasVulnerabilityScanning = hasVulnerabilityScanning
            self.resourceType = resourceType
        }
    }
}

extension Datadog.CsmAgentlessHostAttributes.CloudProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "gcp": .gcp
            case "azure": .azure
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .gcp: "gcp"
        case .azure: "azure"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension Datadog.CsmAgentlessHostAttributes.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws_ec2_instance": .awsEc2Instance
            case "azure_virtual_machine_instance": .azureVirtualMachineInstance
            case "gcp_compute_instance": .gcpComputeInstance
            case "oci_instance": .ociInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsEc2Instance: "aws_ec2_instance"
        case .azureVirtualMachineInstance: "azure_virtual_machine_instance"
        case .gcpComputeInstance: "gcp_compute_instance"
        case .ociInstance: "oci_instance"
        case .other(let value): value
        }
    }
}

extension Datadog.CsmAgentlessHostAttributes {
    public enum CloudProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcp
        case azure
        case oci
        case other(String)
    }
}

extension Datadog.CsmAgentlessHostAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEc2Instance
        case azureVirtualMachineInstance
        case gcpComputeInstance
        case ociInstance
        case other(String)
    }
}
