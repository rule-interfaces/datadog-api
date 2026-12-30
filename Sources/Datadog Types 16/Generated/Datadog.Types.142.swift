public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsRequest
        public var dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthRequest,
            name: String,
            settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsRequest,
            dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
