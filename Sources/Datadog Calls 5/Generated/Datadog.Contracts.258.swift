public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_17

extension Datadog.Path.V2.Incident.Cases {
    public struct Page: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Cases {
    public var page: Datadog.Path.V2.Incident.Cases.Page { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Cases.Page {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(data: Datadog.IncidentCreatePageFromIncidentDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentPageUUIDResponse {
        try await self.contract.v2.incidents.casesValue.page.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.CasesValue.Page.Request.Create(data: data))
    }
}
