public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsResponse
        public var authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsResponse,
            authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
