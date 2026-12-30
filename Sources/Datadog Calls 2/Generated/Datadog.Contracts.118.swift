public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct IncidentType: Sendable {
        package let contract: DatadogContracts.API
        package let incidentTypeId: String
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func incidentType(_ incidentTypeId: String) -> Datadog.Path.V2.Incidents.Config.IncidentType { .init(contract: contract, incidentTypeId: incidentTypeId) }
}

extension Datadog.Path.V2.Incidents.Config.IncidentType {
    public func get() async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse { try await self.contract.v2.incidents.config.types.get(incidentTypeId: self.incidentTypeId) }

    public func update(data: Datadog.IncidentTypePatchData) async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse {
        try await self.contract.v2.incidents.config.types.update(incidentTypeId: self.incidentTypeId, DatadogContracts10.V2.Incidents.Config.Types.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.types.delete(incidentTypeId: self.incidentTypeId) }
}
