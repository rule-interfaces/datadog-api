public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Eudm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var eudm: Datadog.Path.V2.Eudm { .init(contract: contract) }
}
