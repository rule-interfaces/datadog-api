public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_23

extension Datadog.Path.V2.Incident {
    public struct Configurations: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var configurations: Datadog.Path.V2.Incident.Configurations { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Configurations {
    public func create(data: Datadog.IncidentConfigurationDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentConfigurationResponse {
        try await self.contract.v2.incidents.configurations.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Configurations.Request.Create(data: data))
    }

    public func update(data: Datadog.IncidentConfigurationPatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentConfigurationResponse {
        try await self.contract.v2.incidents.configurations.update(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Configurations.Request.Update(data: data))
    }
}
