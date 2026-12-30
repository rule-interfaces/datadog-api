public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct AnthropicUsageAndCosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var anthropicUsageAndCosts: Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts { .init(contract: contract) }
}
