public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct Databricks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var databricks: Datadog.Path.V2.IntegrationInterfaces.Databricks { .init(contract: contract) }
}
