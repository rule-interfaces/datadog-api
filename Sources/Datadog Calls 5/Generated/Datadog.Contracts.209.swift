public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_14

extension Datadog.Path.V2.Case.Relationships {
    public struct ServicenowTickets: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case.Relationships {
    public var servicenowTickets: Datadog.Path.V2.Case.Relationships.ServicenowTickets { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Relationships.ServicenowTickets {
    public func create(data: Datadog.ServiceNowTicketCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.relationships.servicenowTickets.create(caseId: self.caseId, DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Request.Create(data: data))
    }
}
