public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_23

extension Datadog.Path.V2.Incident {
    public struct TimestampOverrides: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var timestampOverrides: Datadog.Path.V2.Incident.TimestampOverrides { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.TimestampOverrides {
    public func list() async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverridesResponse { try await self.contract.v2.incidents.timestampOverrides.list(incidentId: self.incidentId) }

    public func create(data: Datadog.IncidentTimestampOverrideDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverrideResponse {
        try await self.contract.v2.incidents.timestampOverrides.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Create(data: data))
    }
}
