public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.OpenAIUsageAndCostsIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.OpenAIUsageAndCostsIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
