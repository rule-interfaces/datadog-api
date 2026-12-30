import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("openai-compliance-agent-console")
        public var openaiComplianceAgentConsole: Datadog.OpenAIComplianceAgentConsoleIntegrationDataflowRequest?
        @Named("openai-compliance-app-auth-logs")
        public var openaiComplianceAppAuthLogs: Datadog.OpenAIComplianceAppAuthLogsIntegrationDataflowRequest?
        @Named("openai-compliance-app-logs")
        public var openaiComplianceAppLogs: Datadog.OpenAIComplianceAppLogsIntegrationDataflowRequest?
        @Named("openai-compliance-audit-logs")
        public var openaiComplianceAuditLogs: Datadog.OpenAIComplianceAuditLogsIntegrationDataflowRequest?
        @Named("openai-compliance-auth-logs")
        public var openaiComplianceAuthLogs: Datadog.OpenAIComplianceAuthLogsIntegrationDataflowRequest?
        @Named("openai-compliance-codex-logs")
        public var openaiComplianceCodexLogs: Datadog.OpenAIComplianceCodexLogsIntegrationDataflowRequest?
        @Named("openai-compliance-codex-security-logs")
        public var openaiComplianceCodexSecurityLogs: Datadog.OpenAIComplianceCodexSecurityLogsIntegrationDataflowRequest?
        @Named("openai-compliance-conversation-messages")
        public var openaiComplianceConversationMessages: Datadog.OpenAIComplianceConversationMessagesIntegrationDataflowRequest?

        public init(
            openaiComplianceAgentConsole: Datadog.OpenAIComplianceAgentConsoleIntegrationDataflowRequest? = nil,
            openaiComplianceAppAuthLogs: Datadog.OpenAIComplianceAppAuthLogsIntegrationDataflowRequest? = nil,
            openaiComplianceAppLogs: Datadog.OpenAIComplianceAppLogsIntegrationDataflowRequest? = nil,
            openaiComplianceAuditLogs: Datadog.OpenAIComplianceAuditLogsIntegrationDataflowRequest? = nil,
            openaiComplianceAuthLogs: Datadog.OpenAIComplianceAuthLogsIntegrationDataflowRequest? = nil,
            openaiComplianceCodexLogs: Datadog.OpenAIComplianceCodexLogsIntegrationDataflowRequest? = nil,
            openaiComplianceCodexSecurityLogs: Datadog.OpenAIComplianceCodexSecurityLogsIntegrationDataflowRequest? = nil,
            openaiComplianceConversationMessages: Datadog.OpenAIComplianceConversationMessagesIntegrationDataflowRequest? = nil
        ) {
            self.openaiComplianceAgentConsole = openaiComplianceAgentConsole
            self.openaiComplianceAppAuthLogs = openaiComplianceAppAuthLogs
            self.openaiComplianceAppLogs = openaiComplianceAppLogs
            self.openaiComplianceAuditLogs = openaiComplianceAuditLogs
            self.openaiComplianceAuthLogs = openaiComplianceAuthLogs
            self.openaiComplianceCodexLogs = openaiComplianceCodexLogs
            self.openaiComplianceCodexSecurityLogs = openaiComplianceCodexSecurityLogs
            self.openaiComplianceConversationMessages = openaiComplianceConversationMessages
        }
    }
}
