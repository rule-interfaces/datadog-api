public import Datadog_Types

extension Datadog.Path.V2 {
    public struct AiImpact: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var aiImpact: Datadog.Path.V2.AiImpact { .init(contract: contract) }
}
