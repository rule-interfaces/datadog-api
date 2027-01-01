public import Datadog_Calls_1

extension Datadog.Path.V2.RemoteConfig.Products.Asm {
    public struct Waf: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm {
    public var waf: Datadog.Path.V2.RemoteConfig.Products.Asm.Waf { .init(contract: contract) }
}
