public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentConfigurationFilesV2: Hashable, Sendable, JSON.Coded {
        public var agentConfiguration: Datadog.FleetConfigurationLayer?
        public var applicationMonitoringConfiguration: Datadog.FleetConfigurationLayer?
        public var otelCollectorsConfiguration: [Datadog.FleetOtelCollectorConfigurationV2]?
        public var securityAgentConfiguration: Datadog.FleetConfigurationLayer?
        public var systemProbeConfiguration: Datadog.FleetConfigurationLayer?

        public init(
            agentConfiguration: Datadog.FleetConfigurationLayer? = nil,
            applicationMonitoringConfiguration: Datadog.FleetConfigurationLayer? = nil,
            otelCollectorsConfiguration: [Datadog.FleetOtelCollectorConfigurationV2]? = nil,
            securityAgentConfiguration: Datadog.FleetConfigurationLayer? = nil,
            systemProbeConfiguration: Datadog.FleetConfigurationLayer? = nil
        ) {
            self.agentConfiguration = agentConfiguration
            self.applicationMonitoringConfiguration = applicationMonitoringConfiguration
            self.otelCollectorsConfiguration = otelCollectorsConfiguration
            self.securityAgentConfiguration = securityAgentConfiguration
            self.systemProbeConfiguration = systemProbeConfiguration
        }
    }
}
