public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Csm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var csm: Datadog.Path.V2.Csm { .init(contract: contract) }
}
