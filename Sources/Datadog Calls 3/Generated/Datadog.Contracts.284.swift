public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig.Products {
    public struct Rum: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products {
    public var rum: Datadog.Path.V2.RemoteConfig.Products.Rum { .init(contract: contract) }
}
