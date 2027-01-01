public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig.Products {
    public struct Asm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products {
    public var asm: Datadog.Path.V2.RemoteConfig.Products.Asm { .init(contract: contract) }
}
