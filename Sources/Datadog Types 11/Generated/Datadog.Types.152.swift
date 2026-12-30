public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentV2Attributes: Hashable, Sendable, JSON.Coded {
        public var agentVersion: String?
        public var apiKeyName: String?
        public var apiKeyUuid: String?
        public var cloudProvider: String?
        public var clusterName: String?
        public var datadogDataCenter: String?
        public var ecsFargateClusterName: String?
        public var ecsFargateTaskArn: String?
        public var enabledProducts: [String]?
        public var env: [String]?
        public var firstSeenAt: Int64?
        public var fleetPolicies: [String]?
        public var hostname: String?
        public var instrumentationErrorCounts: Int64?
        public var instrumentationStatus: Datadog.FleetAgentV2Attributes.InstrumentationStatus?
        public var integrations: [String]?
        public var ipAddresses: [String]?
        public var isSingleStepInstrumentationEnabled: Bool?
        public var lastRestartAt: Int64?
        public var os: String?
        public var otelCollectorDeploymentTypes: [String]?
        public var otelCollectorDistributions: [String]?
        public var otelCollectorVersions: [String]?
        public var otelResourceAttributes: [String]?
        public var podName: String?
        public var remoteAgentManagement: String?
        public var remoteConfigStatus: String?
        public var services: [String]?
        public var tags: [Datadog.FleetAgentAttributesTagsItems]?
        public var team: String?

        public init(
            agentVersion: String? = nil,
            apiKeyName: String? = nil,
            apiKeyUuid: String? = nil,
            cloudProvider: String? = nil,
            clusterName: String? = nil,
            datadogDataCenter: String? = nil,
            ecsFargateClusterName: String? = nil,
            ecsFargateTaskArn: String? = nil,
            enabledProducts: [String]? = nil,
            env: [String]? = nil,
            firstSeenAt: Int64? = nil,
            fleetPolicies: [String]? = nil,
            hostname: String? = nil,
            instrumentationErrorCounts: Int64? = nil,
            instrumentationStatus: Datadog.FleetAgentV2Attributes.InstrumentationStatus? = nil,
            integrations: [String]? = nil,
            ipAddresses: [String]? = nil,
            isSingleStepInstrumentationEnabled: Bool? = nil,
            lastRestartAt: Int64? = nil,
            os: String? = nil,
            otelCollectorDeploymentTypes: [String]? = nil,
            otelCollectorDistributions: [String]? = nil,
            otelCollectorVersions: [String]? = nil,
            otelResourceAttributes: [String]? = nil,
            podName: String? = nil,
            remoteAgentManagement: String? = nil,
            remoteConfigStatus: String? = nil,
            services: [String]? = nil,
            tags: [Datadog.FleetAgentAttributesTagsItems]? = nil,
            team: String? = nil
        ) {
            self.agentVersion = agentVersion
            self.apiKeyName = apiKeyName
            self.apiKeyUuid = apiKeyUuid
            self.cloudProvider = cloudProvider
            self.clusterName = clusterName
            self.datadogDataCenter = datadogDataCenter
            self.ecsFargateClusterName = ecsFargateClusterName
            self.ecsFargateTaskArn = ecsFargateTaskArn
            self.enabledProducts = enabledProducts
            self.env = env
            self.firstSeenAt = firstSeenAt
            self.fleetPolicies = fleetPolicies
            self.hostname = hostname
            self.instrumentationErrorCounts = instrumentationErrorCounts
            self.instrumentationStatus = instrumentationStatus
            self.integrations = integrations
            self.ipAddresses = ipAddresses
            self.isSingleStepInstrumentationEnabled = isSingleStepInstrumentationEnabled
            self.lastRestartAt = lastRestartAt
            self.os = os
            self.otelCollectorDeploymentTypes = otelCollectorDeploymentTypes
            self.otelCollectorDistributions = otelCollectorDistributions
            self.otelCollectorVersions = otelCollectorVersions
            self.otelResourceAttributes = otelResourceAttributes
            self.podName = podName
            self.remoteAgentManagement = remoteAgentManagement
            self.remoteConfigStatus = remoteConfigStatus
            self.services = services
            self.tags = tags
            self.team = team
        }
    }
}

extension Datadog.FleetAgentV2Attributes.InstrumentationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Datadog.FleetAgentV2Attributes {
    public enum InstrumentationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}
