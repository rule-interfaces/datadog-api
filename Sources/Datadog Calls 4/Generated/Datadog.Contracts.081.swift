public import Datadog_Calls_1

extension Datadog.Path.V2.Security.Asm {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Asm {
    public var services: Datadog.Path.V2.Security.Asm.Services { .init(contract: contract) }
}
