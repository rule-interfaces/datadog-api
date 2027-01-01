public import Datadog_Types

extension Datadog.Path.V2 {
    public struct CodeCoverage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var codeCoverage: Datadog.Path.V2.CodeCoverage { .init(contract: contract) }
}

extension Datadog.Path.V2.CodeCoverage {
    public struct Branch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage {
    public var branch: Datadog.Path.V2.CodeCoverage.Branch { .init(contract: contract) }
}
