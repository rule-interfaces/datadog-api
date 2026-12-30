public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incident {
    public struct TimestampOverride: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incident {
    public func timestampOverride(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incident.TimestampOverride { .init(contract: contract, incidentId: incidentId, id: id) }
}

extension Datadog.Path.V2.Incident.TimestampOverride {
    public func update(data: Datadog.IncidentTimestampOverridePatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverrideResponse {
        try await self.contract.v2.incidents.timestampOverrides.update(incidentId: self.incidentId, id: self.id, DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.timestampOverrides.delete(incidentId: self.incidentId, id: self.id) }
}
