public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct ChatgptEnterprise: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var chatgptEnterprise: Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise { .init(contract: contract) }
}
