public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var codexWorkspaceId: String?

        public init(codexWorkspaceId: String? = nil) {
            self.codexWorkspaceId = codexWorkspaceId
        }
    }
}
