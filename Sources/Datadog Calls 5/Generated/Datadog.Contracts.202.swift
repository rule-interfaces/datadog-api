public import Datadog_Calls_1

extension Datadog.Path.V2.Case {
    public struct CustomAttributes: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var customAttributes: Datadog.Path.V2.Case.CustomAttributes { .init(contract: contract, caseId: caseId) }
}
