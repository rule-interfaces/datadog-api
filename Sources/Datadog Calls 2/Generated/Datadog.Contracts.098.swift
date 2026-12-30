public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct ImpactFields: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var impactFields: Datadog.Path.V2.Incidents.Config.ImpactFields { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.ImpactFields {
    public func list() async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldsResponse { try await self.contract.v2.incidents.config.impactFields.list() }

    public func create(data: Datadog.IncidentImpactFieldDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldResponse {
        try await self.contract.v2.incidents.config.impactFields.create(DatadogContracts10.V2.Incidents.Config.ImpactFields.Request.Create(data: data))
    }
}
