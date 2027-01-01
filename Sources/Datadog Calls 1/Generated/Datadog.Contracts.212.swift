public import Datadog_Types

extension Datadog.Path.V2.Csm {
    public struct Ownership: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm {
    public var ownership: Datadog.Path.V2.Csm.Ownership { .init(contract: contract) }
}
