public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksDataObservabilityJobsMonitoringIntegrationDataflowResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var settings: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowSettingsResponse?

        public init(enabled: Bool? = nil, settings: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowSettingsResponse? = nil) {
            self.enabled = enabled
            self.settings = settings
        }
    }
}
