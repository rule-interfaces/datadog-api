public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.OpenAIComplianceIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.OpenAIComplianceIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.OpenAIComplianceIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.OpenAIComplianceIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
