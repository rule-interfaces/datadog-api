public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var openaiOrgId: String

        public init(openaiOrgId: String) {
            self.openaiOrgId = openaiOrgId
        }
    }
}
