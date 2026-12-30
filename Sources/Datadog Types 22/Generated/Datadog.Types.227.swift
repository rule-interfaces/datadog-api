public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsResponse
        public var authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.TemporalCloudOpenMetricsIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsResponse,
            authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.TemporalCloudOpenMetricsIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
