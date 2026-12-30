public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct OpenaiUsageAndCosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var openaiUsageAndCosts: Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts { .init(contract: contract) }
}
