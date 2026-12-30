public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthRequest
        public var name: String

        public init(authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthRequest, name: String) {
            self.authentication = authentication
            self.name = name
        }
    }
}
