public import Coder
import Datadog_Contracts_5
public import Datadog_Types
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config.Global {
    public struct IncidentHandle: Sendable {
        package let contract: DatadogContracts.API
        package let incidentHandleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config.Global {
    public func incidentHandle(_ incidentHandleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.Global.IncidentHandle {
        .init(contract: contract, incidentHandleId: incidentHandleId)
    }
}

extension Datadog.Path.V2.Incidents.Config.Global.IncidentHandle {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.global.incidentHandles.delete(incidentHandleId: self.incidentHandleId) }
}
