import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("openai-compliance-agent-console")
        public var openaiComplianceAgentConsole: Datadog.OpenAIComplianceAgentConsoleIntegrationDataflowResponse?
        @Named("openai-compliance-app-auth-logs")
        public var openaiComplianceAppAuthLogs: Datadog.OpenAIComplianceAppAuthLogsIntegrationDataflowResponse?
        @Named("openai-compliance-app-logs")
        public var openaiComplianceAppLogs: Datadog.OpenAIComplianceAppLogsIntegrationDataflowResponse?
        @Named("openai-compliance-audit-logs")
        public var openaiComplianceAuditLogs: Datadog.OpenAIComplianceAuditLogsIntegrationDataflowResponse?
        @Named("openai-compliance-auth-logs")
        public var openaiComplianceAuthLogs: Datadog.OpenAIComplianceAuthLogsIntegrationDataflowResponse?
        @Named("openai-compliance-codex-logs")
        public var openaiComplianceCodexLogs: Datadog.OpenAIComplianceCodexLogsIntegrationDataflowResponse?
        @Named("openai-compliance-codex-security-logs")
        public var openaiComplianceCodexSecurityLogs: Datadog.OpenAIComplianceCodexSecurityLogsIntegrationDataflowResponse?
        @Named("openai-compliance-conversation-messages")
        public var openaiComplianceConversationMessages: Datadog.OpenAIComplianceConversationMessagesIntegrationDataflowResponse?

        public init(
            openaiComplianceAgentConsole: Datadog.OpenAIComplianceAgentConsoleIntegrationDataflowResponse? = nil,
            openaiComplianceAppAuthLogs: Datadog.OpenAIComplianceAppAuthLogsIntegrationDataflowResponse? = nil,
            openaiComplianceAppLogs: Datadog.OpenAIComplianceAppLogsIntegrationDataflowResponse? = nil,
            openaiComplianceAuditLogs: Datadog.OpenAIComplianceAuditLogsIntegrationDataflowResponse? = nil,
            openaiComplianceAuthLogs: Datadog.OpenAIComplianceAuthLogsIntegrationDataflowResponse? = nil,
            openaiComplianceCodexLogs: Datadog.OpenAIComplianceCodexLogsIntegrationDataflowResponse? = nil,
            openaiComplianceCodexSecurityLogs: Datadog.OpenAIComplianceCodexSecurityLogsIntegrationDataflowResponse? = nil,
            openaiComplianceConversationMessages: Datadog.OpenAIComplianceConversationMessagesIntegrationDataflowResponse? = nil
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
