public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsResponse
        public var authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsResponse,
            authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
