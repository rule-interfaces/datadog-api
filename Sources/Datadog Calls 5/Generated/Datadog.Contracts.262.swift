public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.Incident.Pages {
    public struct Link: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Pages {
    public var link: Datadog.Path.V2.Incident.Pages.Link { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Pages.Link {
    public func create(data: Datadog.IncidentOnCallPageDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse {
        try await self.contract.v2.incidents.pages.link.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Pages.Link.Request.Create(data: data))
    }
}
