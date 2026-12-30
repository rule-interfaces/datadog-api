public import Datadog_Types

extension Datadog.Path.V2.Cost.Commitments {
    public struct Coverage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments {
    public var coverage: Datadog.Path.V2.Cost.Commitments.Coverage { .init(contract: contract) }
}
