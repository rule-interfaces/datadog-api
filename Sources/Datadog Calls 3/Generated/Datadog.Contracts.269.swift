public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig {
    public struct Products: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig {
    public var products: Datadog.Path.V2.RemoteConfig.Products { .init(contract: contract) }
}
