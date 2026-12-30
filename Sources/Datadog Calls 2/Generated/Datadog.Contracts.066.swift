public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_19
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2.Governance {
    public struct TelemetryQuota: Sendable {
        package let contract: DatadogContracts.API
        package let quotaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Governance {
    public func telemetryQuota(_ quotaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Governance.TelemetryQuota { .init(contract: contract, quotaId: quotaId) }
}

extension Datadog.Path.V2.Governance.TelemetryQuota {
    public func get() async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse { try await self.contract.v2.governance.telemetryQuotas.get(quotaId: self.quotaId) }

    public func update(data: Datadog.TelemetryQuotaUpdateData) async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse {
        try await self.contract.v2.governance.telemetryQuotas.update(quotaId: self.quotaId, DatadogContracts9.V2.Governance.TelemetryQuotas.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.governance.telemetryQuotas.delete(quotaId: self.quotaId) }
}
