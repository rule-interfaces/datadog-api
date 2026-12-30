public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsRequest?
        public var name: String?

        public init(authentication: Datadog.OpenAIAuditLogsIntegrationAccountBearerTokenAuthUpdate? = nil, dataflows: Datadog.OpenAIAuditLogsIntegrationDataflowsRequest? = nil, name: String? = nil) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
        }
    }
}
