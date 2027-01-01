public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig.Products.Rum {
    public struct Configs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Rum {
    public var configs: Datadog.Path.V2.RemoteConfig.Products.Rum.Configs { .init(contract: contract) }
}
