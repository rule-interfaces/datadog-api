public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct Case: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Security.Findings {
    public func `case`(_ caseId: String) -> Datadog.Path.V2.Security.Findings.Case { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Security.Findings.Case {
    public func update(data: Datadog.AttachCaseRequestData? = nil) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse {
        try await self.contract.v2.security.findings.casesValue.update(caseId: self.caseId, DatadogContracts10.V2.Security.Findings.CasesValue.Request.Update(data: data))
    }
}
