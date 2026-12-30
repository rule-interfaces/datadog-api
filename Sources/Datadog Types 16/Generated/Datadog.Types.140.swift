public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate?
        public var dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsRequest?
        public var name: String?

        public init(
            authentication: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate? = nil,
            dataflows: Datadog.AnthropicUsageAndCostsIntegrationDataflowsRequest? = nil,
            name: String? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
        }
    }
}
