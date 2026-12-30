public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var openaiComplianceWorkspaceId: String

        public init(openaiComplianceWorkspaceId: String) {
            self.openaiComplianceWorkspaceId = openaiComplianceWorkspaceId
        }
    }
}
