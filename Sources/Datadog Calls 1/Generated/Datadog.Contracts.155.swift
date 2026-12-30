public import Datadog_Types

extension Datadog.Path.V2 {
    public struct ComplianceFindings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var complianceFindings: Datadog.Path.V2.ComplianceFindings { .init(contract: contract) }
}
