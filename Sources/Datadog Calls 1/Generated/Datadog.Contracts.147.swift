public import Datadog_Types

extension Datadog.Path.V2 {
    public struct CodeCoverage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var codeCoverage: Datadog.Path.V2.CodeCoverage { .init(contract: contract) }
}
