public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incident {
    public struct Responder: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let responderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incident {
    public func responder(_ responderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incident.Responder { .init(contract: contract, incidentId: incidentId, responderId: responderId) }
}

extension Datadog.Path.V2.Incident.Responder {
    public func get() async throws(Datadog.Failure) -> Datadog.IncidentResponderResponse {
        try await self.contract.v2.incidents.responders.get(incidentId: self.incidentId, responderId: self.responderId)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.responders.delete(incidentId: self.incidentId, responderId: self.responderId) }
}
