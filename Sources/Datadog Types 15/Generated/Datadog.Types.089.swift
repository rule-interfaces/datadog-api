public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsRequest

        public init(
            authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsRequest
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
