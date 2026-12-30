public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct Cases: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var cases: Datadog.Path.V2.Security.Findings.Cases { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Cases {
    public func create(data: [Datadog.CreateCaseRequestData]) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray {
        try await self.contract.v2.security.findings.casesValue.create(DatadogContracts1.V2.Security.Findings.CasesValue.Request.Create(data: data))
    }

    public func delete(data: Datadog.DetachCaseRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.security.findings.casesValue.delete(DatadogContracts1.V2.Security.Findings.CasesValue.Request.Delete(data: data))
    }
}
