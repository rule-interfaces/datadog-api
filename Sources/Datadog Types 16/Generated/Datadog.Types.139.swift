public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest
        public var name: String
        public var dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsRequest?

        public init(authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest, name: String, dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsRequest? = nil) {
            self.authentication = authentication
            self.name = name
            self.dataflows = dataflows
        }
    }
}
