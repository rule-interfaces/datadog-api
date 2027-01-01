import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Cases {
    public struct CaseType: Sendable {
        package let contract: DatadogContracts.API
        package let caseTypeId: String
    }
}

extension Datadog.Path.V2.Cases {
    public func caseType(_ caseTypeId: String) -> Datadog.Path.V2.Cases.CaseType { .init(contract: contract, caseTypeId: caseTypeId) }
}

extension Datadog.Path.V2.Cases.CaseType {
    public func replace(data: Datadog.CaseTypeUpdate) async throws(Datadog.Failure) -> Datadog.CaseTypeResponse {
        try await self.contract.v2.casesValue.types.replace(caseTypeId: self.caseTypeId, DatadogContracts1.V2.CasesValue.Types.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.types.delete(caseTypeId: self.caseTypeId) }
}
