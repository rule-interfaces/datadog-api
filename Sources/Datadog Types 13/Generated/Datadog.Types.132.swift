import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("openai-audit-logs")
        public var openaiAuditLogs: Datadog.OpenAIAuditLogsAuditLogsIntegrationDataflowRequest

        public init(openaiAuditLogs: Datadog.OpenAIAuditLogsAuditLogsIntegrationDataflowRequest) {
            self.openaiAuditLogs = openaiAuditLogs
        }
    }
}
