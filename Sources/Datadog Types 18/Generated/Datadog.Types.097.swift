public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.OpenAIComplianceIntegrationAccountSettingsRequest
        public var dataflows: Datadog.OpenAIComplianceIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.OpenAIComplianceIntegrationAccountSettingsRequest,
            dataflows: Datadog.OpenAIComplianceIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
