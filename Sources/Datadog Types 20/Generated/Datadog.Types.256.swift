public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthResponse?
        public var dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsResponse?

        public init(
            name: String,
            authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthResponse? = nil,
            dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
