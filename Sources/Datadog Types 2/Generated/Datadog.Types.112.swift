public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostAttributes: Hashable, Sendable, JSON.Coded {
        public var source: Datadog.CsmUnifiedHostAttributes.Source
        public var accountId: String?
        public var agentCsmVmContainersEnabled: Bool?
        public var agentCsmVmHostsEnabled: Bool?
        public var agentCwsEnabled: Bool?
        public var agentPostureManagement: Bool?
        public var agentVersion: String?
        public var agentlessPostureManagement: Bool?
        public var agentlessVulnerabilityScanning: Bool?
        public var cloudProvider: Datadog.CsmUnifiedHostAttributes.CloudProvider?
        public var clusterName: String?
        public var datadogAgentKey: String?
        public var env: [String]?
        public var hostId: Int64?
        public var installMethodTool: String?
        public var os: String?
        public var resourceType: Datadog.CsmUnifiedHostAttributes.ResourceType?

        public init(
            source: Datadog.CsmUnifiedHostAttributes.Source,
            accountId: String? = nil,
            agentCsmVmContainersEnabled: Bool? = nil,
            agentCsmVmHostsEnabled: Bool? = nil,
            agentCwsEnabled: Bool? = nil,
            agentPostureManagement: Bool? = nil,
            agentVersion: String? = nil,
            agentlessPostureManagement: Bool? = nil,
            agentlessVulnerabilityScanning: Bool? = nil,
            cloudProvider: Datadog.CsmUnifiedHostAttributes.CloudProvider? = nil,
            clusterName: String? = nil,
            datadogAgentKey: String? = nil,
            env: [String]? = nil,
            hostId: Int64? = nil,
            installMethodTool: String? = nil,
            os: String? = nil,
            resourceType: Datadog.CsmUnifiedHostAttributes.ResourceType? = nil
        ) {
            self.source = source
            self.accountId = accountId
            self.agentCsmVmContainersEnabled = agentCsmVmContainersEnabled
            self.agentCsmVmHostsEnabled = agentCsmVmHostsEnabled
            self.agentCwsEnabled = agentCwsEnabled
            self.agentPostureManagement = agentPostureManagement
            self.agentVersion = agentVersion
            self.agentlessPostureManagement = agentlessPostureManagement
            self.agentlessVulnerabilityScanning = agentlessVulnerabilityScanning
            self.cloudProvider = cloudProvider
            self.clusterName = clusterName
            self.datadogAgentKey = datadogAgentKey
            self.env = env
            self.hostId = hostId
            self.installMethodTool = installMethodTool
            self.os = os
            self.resourceType = resourceType
        }
    }
}

extension Datadog.CsmUnifiedHostAttributes.CloudProvider {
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

extension Datadog.CsmUnifiedHostAttributes.ResourceType {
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

extension Datadog.CsmUnifiedHostAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent": .agent
            case "agentless": .agentless
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agent: "agent"
        case .agentless: "agentless"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Datadog.CsmUnifiedHostAttributes {
    public enum CloudProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcp
        case azure
        case oci
        case other(String)
    }
}

extension Datadog.CsmUnifiedHostAttributes {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEc2Instance
        case azureVirtualMachineInstance
        case gcpComputeInstance
        case ociInstance
        case other(String)
    }
}

extension Datadog.CsmUnifiedHostAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case agentless
        case both
        case other(String)
    }
}
