public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentsAttributes: Hashable, Sendable, JSON.Coded {
        public var agentVersion: String?
        public var awsFargate: String?
        public var clusterName: [String]?
        public var datadogAgent: String?
        public var ecsFargateTaskArn: String?
        public var envs: [String]?
        public var hostId: Int64?
        public var hostname: String?
        public var installMethodInstallerVersion: String?
        public var installMethodTool: String?
        public var isCsmVmContainersEnabled: Bool?
        public var isCsmVmHostsEnabled: Bool?
        public var isCspmEnabled: Bool?
        public var isCwsEnabled: Bool?
        public var isCwsRemoteConfigurationEnabled: Bool?
        public var isRemoteConfigurationEnabled: Bool?
        public var os: String?

        public init(
            agentVersion: String? = nil,
            awsFargate: String? = nil,
            clusterName: [String]? = nil,
            datadogAgent: String? = nil,
            ecsFargateTaskArn: String? = nil,
            envs: [String]? = nil,
            hostId: Int64? = nil,
            hostname: String? = nil,
            installMethodInstallerVersion: String? = nil,
            installMethodTool: String? = nil,
            isCsmVmContainersEnabled: Bool? = nil,
            isCsmVmHostsEnabled: Bool? = nil,
            isCspmEnabled: Bool? = nil,
            isCwsEnabled: Bool? = nil,
            isCwsRemoteConfigurationEnabled: Bool? = nil,
            isRemoteConfigurationEnabled: Bool? = nil,
            os: String? = nil
        ) {
            self.agentVersion = agentVersion
            self.awsFargate = awsFargate
            self.clusterName = clusterName
            self.datadogAgent = datadogAgent
            self.ecsFargateTaskArn = ecsFargateTaskArn
            self.envs = envs
            self.hostId = hostId
            self.hostname = hostname
            self.installMethodInstallerVersion = installMethodInstallerVersion
            self.installMethodTool = installMethodTool
            self.isCsmVmContainersEnabled = isCsmVmContainersEnabled
            self.isCsmVmHostsEnabled = isCsmVmHostsEnabled
            self.isCspmEnabled = isCspmEnabled
            self.isCwsEnabled = isCwsEnabled
            self.isCwsRemoteConfigurationEnabled = isCwsRemoteConfigurationEnabled
            self.isRemoteConfigurationEnabled = isRemoteConfigurationEnabled
            self.os = os
        }
    }
}
