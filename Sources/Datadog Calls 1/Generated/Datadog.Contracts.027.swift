public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Agenthealth: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var agenthealth: Datadog.Path.V2.Agenthealth { .init(contract: contract) }
}
