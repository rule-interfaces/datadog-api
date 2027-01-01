public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_10

extension Datadog.Path.V2.Case {
    public struct Cell: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
        package let cellId: String
    }
}

extension Datadog.Path.V2.Case {
    public func cell(_ cellId: String) -> Datadog.Path.V2.Case.Cell { .init(contract: contract, caseId: caseId, cellId: cellId) }
}

extension Datadog.Path.V2.Case.Cell {
    public func replace(data: Datadog.CaseUpdateComment) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.comment.replace(caseId: self.caseId, cellId: self.cellId, DatadogContracts1.V2.CasesValue.Comment.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.comment.delete(caseId: self.caseId, cellId: self.cellId) }
}
