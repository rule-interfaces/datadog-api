public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Config {
    public struct RetentionQuotaStep: Sendable {
        package let contract: DatadogContracts.API
        package let scopeType: String
        package let scopeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Rum.Config {
    public func retentionQuota(_ scopeType: String, _ scopeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Rum.Config.RetentionQuotaStep {
        .init(contract: contract, scopeType: scopeType, scopeId: scopeId)
    }
}

extension Datadog.Path.V2.Rum.Config.RetentionQuotaStep {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMRetentionQuotaConfigResponse {
        try await self.contract.v2.rum.config.retentionQuota.get(scopeType: self.scopeType, scopeId: self.scopeId)
    }

    public func replace(data: Datadog.RUMRetentionQuotaConfigUpdateData) async throws(Datadog.Failure) -> Datadog.RUMRetentionQuotaConfigResponse {
        try await self.contract.v2.rum.config.retentionQuota.replace(scopeType: self.scopeType, scopeId: self.scopeId, DatadogContracts18.V2.Rum.Config.RetentionQuota.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.config.retentionQuota.delete(scopeType: self.scopeType, scopeId: self.scopeId) }
}
