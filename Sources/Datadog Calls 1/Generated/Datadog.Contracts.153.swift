public import Datadog_Types

extension Datadog.Path.V2.CodeCoverage {
    public struct Pr: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage {
    public var pr: Datadog.Path.V2.CodeCoverage.Pr { .init(contract: contract) }
}
