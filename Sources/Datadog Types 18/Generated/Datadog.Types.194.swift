import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("openai-audit-logs")
        public var openaiAuditLogs: Datadog.OpenAIAuditLogsAuditLogsIntegrationDataflowResponse?

        public init(openaiAuditLogs: Datadog.OpenAIAuditLogsAuditLogsIntegrationDataflowResponse? = nil) {
            self.openaiAuditLogs = openaiAuditLogs
        }
    }
}
