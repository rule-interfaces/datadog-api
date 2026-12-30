public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsResponse?

        public init(name: String, authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthResponse? = nil, dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsResponse? = nil) {
            self.name = name
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
