public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig.Products {
    public struct Cws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products {
    public var cws: Datadog.Path.V2.RemoteConfig.Products.Cws { .init(contract: contract) }
}
