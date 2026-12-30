public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct Asm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var asm: Datadog.Path.V2.Security.Asm { .init(contract: contract) }
}
