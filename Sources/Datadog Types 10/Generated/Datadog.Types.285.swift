public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksDataObservabilityQualityMonitoringIntegrationDataflowResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var settings: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowSettingsResponse?

        public init(enabled: Bool? = nil, settings: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowSettingsResponse? = nil) {
            self.enabled = enabled
            self.settings = settings
        }
    }
}
