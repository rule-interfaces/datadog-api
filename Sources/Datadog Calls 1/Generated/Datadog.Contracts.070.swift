public import Datadog_Types

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public struct Slugs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public var slugs: Datadog.Path.V2.AppBuilder.Blueprints.Slugs { .init(contract: contract) }
}
