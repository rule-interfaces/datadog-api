public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.ChatGPTEnterpriseIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.ChatGPTEnterpriseIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.ChatGPTEnterpriseIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
