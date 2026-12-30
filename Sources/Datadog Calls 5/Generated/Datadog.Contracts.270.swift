public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_22

extension Datadog.Path.V2.Incident {
    public struct Attachment: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let attachmentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public func attachment(_ attachmentId: String) -> Datadog.Path.V2.Incident.Attachment { .init(contract: contract, incidentId: incidentId, attachmentId: attachmentId) }
}

extension Datadog.Path.V2.Incident.Attachment {
    public func update(include: String? = nil, data: Datadog.PatchAttachmentRequestData? = nil) async throws(Datadog.Failure) -> Datadog.Attachment {
        try await self.contract.v2.incidents.attachments.update(
            incidentId: self.incidentId,
            attachmentId: self.attachmentId,
            DatadogContracts10.V2.Incidents.Attachments.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Attachments.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.attachments.delete(incidentId: self.incidentId, attachmentId: self.attachmentId) }
}
