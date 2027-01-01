public import Datadog_Types

extension Datadog.Path.V2.AppBuilder {
    public struct Blueprint: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder {
    public var blueprint: Datadog.Path.V2.AppBuilder.Blueprint { .init(contract: contract) }
}
