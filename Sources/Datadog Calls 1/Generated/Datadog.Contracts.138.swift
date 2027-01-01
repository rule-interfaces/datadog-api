public import Datadog_Types

extension Datadog.Path.V2.CodeCoverage {
    public struct Commit: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage {
    public var commit: Datadog.Path.V2.CodeCoverage.Commit { .init(contract: contract) }
}
