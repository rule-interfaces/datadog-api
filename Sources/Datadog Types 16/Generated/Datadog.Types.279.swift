import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("anthropic-compliance-logs")
        public var anthropicComplianceLogs: Datadog.ClaudeComplianceComplianceLogsIntegrationDataflowResponse?

        public init(anthropicComplianceLogs: Datadog.ClaudeComplianceComplianceLogsIntegrationDataflowResponse? = nil) {
            self.anthropicComplianceLogs = anthropicComplianceLogs
        }
    }
}
