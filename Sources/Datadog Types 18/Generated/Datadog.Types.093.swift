public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthRequest
        public var dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsRequest
        public var name: String

        public init(authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthRequest, dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsRequest, name: String) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
        }
    }
}
