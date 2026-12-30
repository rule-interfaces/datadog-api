public import Datadog_Calls_1

extension Datadog.Path.V2.Case {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var relationships: Datadog.Path.V2.Case.Relationships { .init(contract: contract, caseId: caseId) }
}
