public import Datadog_Types

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public struct IntegrationId: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public var integrationId: Datadog.Path.V2.AppBuilder.Blueprints.IntegrationId { .init(contract: contract) }
}
