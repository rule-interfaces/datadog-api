public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentInfoDetailsV2: Hashable, Sendable, JSON.Coded {
        public var activeHaAgent: String?
        public var agentVersion: String?
        public var apiKeyName: String?
        public var apiKeyUuid: String?
        public var cloudProvider: String?
        public var clusterName: String?
        public var configId: String?
        public var datadogAgentKey: String?
        public var datadogDataCenter: String?
        public var ecsFargateClusterName: String?
        public var ecsFargateTaskArn: String?
        public var enabledProducts: [String]?
        public var env: [String]?
        public var firstSeenAt: Int64?
        public var haAgentHosts: [String]?
        public var haAgentState: String?
        public var hostname: String?
        public var hostnameAliases: [String]?
        public var installMethodInstallerVersion: String?
        public var installMethodTool: String?
        public var ipAddresses: [String]?
        public var isSingleStepInstrumentationEnabled: Bool?
        public var lastRestartAt: Int64?
        public var os: String?
        public var osVersion: String?
        public var otelCollectors: [JSON]?
        public var podName: String?
        public var preferredHaActiveAgent: String?
        public var pythonVersion: String?
        public var region: [String]?
        public var remoteAgentManagement: String?
        public var remoteConfigStatus: String?
        public var services: [String]?
        public var supportAgentUpgrade: Bool?
        public var tags: [String]?
        public var team: String?

        public init(
            activeHaAgent: String? = nil,
            agentVersion: String? = nil,
            apiKeyName: String? = nil,
            apiKeyUuid: String? = nil,
            cloudProvider: String? = nil,
            clusterName: String? = nil,
            configId: String? = nil,
            datadogAgentKey: String? = nil,
            datadogDataCenter: String? = nil,
            ecsFargateClusterName: String? = nil,
            ecsFargateTaskArn: String? = nil,
            enabledProducts: [String]? = nil,
            env: [String]? = nil,
            firstSeenAt: Int64? = nil,
            haAgentHosts: [String]? = nil,
            haAgentState: String? = nil,
            hostname: String? = nil,
            hostnameAliases: [String]? = nil,
            installMethodInstallerVersion: String? = nil,
            installMethodTool: String? = nil,
            ipAddresses: [String]? = nil,
            isSingleStepInstrumentationEnabled: Bool? = nil,
            lastRestartAt: Int64? = nil,
            os: String? = nil,
            osVersion: String? = nil,
            otelCollectors: [JSON]? = nil,
            podName: String? = nil,
            preferredHaActiveAgent: String? = nil,
            pythonVersion: String? = nil,
            region: [String]? = nil,
            remoteAgentManagement: String? = nil,
            remoteConfigStatus: String? = nil,
            services: [String]? = nil,
            supportAgentUpgrade: Bool? = nil,
            tags: [String]? = nil,
            team: String? = nil
        ) {
            self.activeHaAgent = activeHaAgent
            self.agentVersion = agentVersion
            self.apiKeyName = apiKeyName
            self.apiKeyUuid = apiKeyUuid
            self.cloudProvider = cloudProvider
            self.clusterName = clusterName
            self.configId = configId
            self.datadogAgentKey = datadogAgentKey
            self.datadogDataCenter = datadogDataCenter
            self.ecsFargateClusterName = ecsFargateClusterName
            self.ecsFargateTaskArn = ecsFargateTaskArn
            self.enabledProducts = enabledProducts
            self.env = env
            self.firstSeenAt = firstSeenAt
            self.haAgentHosts = haAgentHosts
            self.haAgentState = haAgentState
            self.hostname = hostname
            self.hostnameAliases = hostnameAliases
            self.installMethodInstallerVersion = installMethodInstallerVersion
            self.installMethodTool = installMethodTool
            self.ipAddresses = ipAddresses
            self.isSingleStepInstrumentationEnabled = isSingleStepInstrumentationEnabled
            self.lastRestartAt = lastRestartAt
            self.os = os
            self.osVersion = osVersion
            self.otelCollectors = otelCollectors
            self.podName = podName
            self.preferredHaActiveAgent = preferredHaActiveAgent
            self.pythonVersion = pythonVersion
            self.region = region
            self.remoteAgentManagement = remoteAgentManagement
            self.remoteConfigStatus = remoteConfigStatus
            self.services = services
            self.supportAgentUpgrade = supportAgentUpgrade
            self.tags = tags
            self.team = team
        }
    }
}
