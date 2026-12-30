public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct AzureOpenai: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var azureOpenai: Datadog.Path.V2.IntegrationInterfaces.AzureOpenai { .init(contract: contract) }
}
