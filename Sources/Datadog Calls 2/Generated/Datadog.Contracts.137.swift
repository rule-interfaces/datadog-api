public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct CoreweaveCloud: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var coreweaveCloud: Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud { .init(contract: contract) }
}
