public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct Snowflake: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var snowflake: Datadog.Path.V2.IntegrationInterfaces.Snowflake { .init(contract: contract) }
}
