public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_22
public import Datadog_Types_4

extension Datadog.Path.V2.Case.Relationships {
    public struct Incidents: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case.Relationships {
    public var incidents: Datadog.Path.V2.Case.Relationships.Incidents { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Relationships.Incidents {
    public func create(data: Datadog.IncidentRelationshipData) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.relationships.incidents.create(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Relationships.Incidents.Request.Create(data: data))
    }
}
