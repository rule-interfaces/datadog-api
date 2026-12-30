public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate?
        public var name: String?
        public var settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate? = nil,
            name: String? = nil,
            settings: Datadog.TemporalCloudOpenMetricsIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
        }
    }
}
