public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.OpenAIComplianceIntegrationAccountSettingsResponse
        public var authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.OpenAIComplianceIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.OpenAIComplianceIntegrationAccountSettingsResponse,
            authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.OpenAIComplianceIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
