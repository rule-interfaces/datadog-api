public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.Incident.Attachments {
    public struct Postmortems: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Attachments {
    public var postmortems: Datadog.Path.V2.Incident.Attachments.Postmortems { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Attachments.Postmortems {
    public func create(data: Datadog.PostmortemAttachmentRequestData) async throws(Datadog.Failure) -> Datadog.Attachment {
        try await self.contract.v2.incidents.attachments.postmortems.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Attachments.Postmortems.Request.Create(data: data))
    }
}
