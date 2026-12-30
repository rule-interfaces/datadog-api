public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.Incidents.Config.Global {
    public struct IncidentHandles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config.Global {
    public var incidentHandles: Datadog.Path.V2.Incidents.Config.Global.IncidentHandles { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Global.IncidentHandles {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentHandlesResponse {
        try await self.contract.v2.incidents.config.global.incidentHandles.list(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ListQuery(include: include))
    }

    public func create(data: Datadog.IncidentHandleDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentHandleResponse {
        try await self.contract.v2.incidents.config.global.incidentHandles.create(
            DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.CreateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Create(data: data)
        )
    }

    public func replace(data: Datadog.IncidentHandleDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentHandleResponse {
        try await self.contract.v2.incidents.config.global.incidentHandles.replace(
            DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ReplaceQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Replace(data: data)
        )
    }
}
