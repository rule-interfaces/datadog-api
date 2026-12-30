public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_1

extension Datadog.Path.V2.Case.Relationships {
    public struct Notebook: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case.Relationships {
    public var notebook: Datadog.Path.V2.Case.Relationships.Notebook { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Relationships.Notebook {
    public func create(data: Datadog.CaseInvestigationNotebookCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.relationships.notebook.create(caseId: self.caseId, DatadogContracts5.V2.CasesValue.Relationships.Notebook.Request.Create(data: data))
    }
}
