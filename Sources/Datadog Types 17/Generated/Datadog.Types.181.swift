public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentDetailV2Attributes: Hashable, Sendable, JSON.Coded {
        public var agentInfos: Datadog.FleetAgentInfoDetailsV2
        public var configurationFiles: Datadog.FleetAgentConfigurationFilesV2?
        public var integrations: Datadog.FleetIntegrationsByStatusV2?

        @inline(never)
        public init(agentInfos: Datadog.FleetAgentInfoDetailsV2, configurationFiles: Datadog.FleetAgentConfigurationFilesV2? = nil, integrations: Datadog.FleetIntegrationsByStatusV2? = nil) {
            self.agentInfos = agentInfos
            self.configurationFiles = configurationFiles
            self.integrations = integrations
        }
    }
}
