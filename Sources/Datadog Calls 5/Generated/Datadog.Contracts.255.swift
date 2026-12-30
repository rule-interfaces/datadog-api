public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_16
public import Datadog_Types_22

extension Datadog.Path.V2.Incident {
    public struct Attachments: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var attachments: Datadog.Path.V2.Incident.Attachments { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Attachments {
    public func list(filterAttachmentType: String? = nil, include: String? = nil) async throws(Datadog.Failure) -> Datadog.AttachmentArray {
        try await self.contract.v2.incidents.attachments.list(
            incidentId: self.incidentId,
            DatadogContracts10.V2.Incidents.Attachments.Request.ListQuery(filterAttachmentType: filterAttachmentType, include: include)
        )
    }

    public func create(include: String? = nil, data: Datadog.CreateAttachmentRequestData? = nil) async throws(Datadog.Failure) -> Datadog.Attachment {
        try await self.contract.v2.incidents.attachments.create(
            incidentId: self.incidentId,
            DatadogContracts10.V2.Incidents.Attachments.Request.CreateQuery(include: include),
            DatadogContracts10.V2.Incidents.Attachments.Request.Create(data: data)
        )
    }
}
