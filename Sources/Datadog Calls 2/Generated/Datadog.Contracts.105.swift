public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct Types: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var types: Datadog.Path.V2.Incidents.Config.Types { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Types {
    public func list(includeDeleted: Bool? = nil) async throws(Datadog.Failure) -> Datadog.IncidentTypeListResponse {
        try await self.contract.v2.incidents.config.types.list(DatadogContracts10.V2.Incidents.Config.Types.Request.ListQuery(includeDeleted: includeDeleted))
    }

    public func create(data: Datadog.IncidentTypeCreateData) async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse {
        try await self.contract.v2.incidents.config.types.create(DatadogContracts10.V2.Incidents.Config.Types.Request.Create(data: data))
    }
}
