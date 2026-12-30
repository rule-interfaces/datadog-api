public import Datadog_Types

extension Datadog.Path.V2 {
    public struct AiGuard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var aiGuard: Datadog.Path.V2.AiGuard { .init(contract: contract) }
}
