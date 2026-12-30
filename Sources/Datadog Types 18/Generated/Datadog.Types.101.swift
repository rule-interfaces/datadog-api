public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsRequest
        public var dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsRequest,
            dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
