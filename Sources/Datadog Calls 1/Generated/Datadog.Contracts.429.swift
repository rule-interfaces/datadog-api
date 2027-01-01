public import Coder
import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct ImpactField: Sendable {
        package let contract: DatadogContracts.API
        package let fieldId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func impactField(_ fieldId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.ImpactField { .init(contract: contract, fieldId: fieldId) }
}

extension Datadog.Path.V2.Incidents.Config.ImpactField {
    public func replace(data: Datadog.IncidentImpactFieldDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentImpactFieldResponse {
        try await self.contract.v2.incidents.config.impactFields.replace(fieldId: self.fieldId, DatadogContracts5.V2.Incidents.Config.ImpactFields.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.impactFields.delete(fieldId: self.fieldId) }
}
