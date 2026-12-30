public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_22
public import Datadog_Types_6

extension Datadog.Path.V2.Case.Relationships {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case.Relationships {
    public var project: Datadog.Path.V2.Case.Relationships.Project { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Relationships.Project {
    public func update(data: Datadog.ProjectRelationshipData) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.relationships.project.update(caseId: self.caseId, DatadogContracts5.V2.CasesValue.Relationships.Project.Request.Update(data: data))
    }
}
