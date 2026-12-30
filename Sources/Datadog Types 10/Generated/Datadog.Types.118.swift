public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthUpdate?
        public var name: String?

        public init(authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthUpdate? = nil, name: String? = nil) {
            self.authentication = authentication
            self.name = name
        }
    }
}
