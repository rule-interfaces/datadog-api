public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.ClaudeComplianceIntegrationDataflowsResponse?

        public init(name: String, authentication: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse? = nil, dataflows: Datadog.ClaudeComplianceIntegrationDataflowsResponse? = nil) {
            self.name = name
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
