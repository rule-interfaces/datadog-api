public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Usage {
    public struct Quota: Sendable {
        package let contract: DatadogContracts.API
        package let quotaNamespace: String
        package let id: String
    }
}

extension Datadog.Path.V2.Usage {
    public func quota(_ quotaNamespace: String, _ id: String) -> Datadog.Path.V2.Usage.Quota { .init(contract: contract, quotaNamespace: quotaNamespace, id: id) }
}

extension Datadog.Path.V2.Usage.Quota {
    public func get(includeDescendants: Bool? = nil) async throws(Datadog.Failure) -> Datadog.UsageQuotaResponse {
        try await self.contract.v2.usage.quotas.get(
            quotaNamespace: self.quotaNamespace,
            id: self.id,
            DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceIdQuery(includeDescendants: includeDescendants)
        )
    }

    public func update(data: Datadog.UsageQuotaUpdateData, includeDescendants: Bool? = nil) async throws(Datadog.Failure) -> Datadog.UsageQuotaResponse {
        try await self.contract.v2.usage.quotas.update(
            quotaNamespace: self.quotaNamespace,
            id: self.id,
            DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceIdQuery(includeDescendants: includeDescendants),
            DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceId(data: data)
        )
    }

    public func delete(includeDescendants: Bool? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.usage.quotas.delete(quotaNamespace: self.quotaNamespace, id: self.id, DatadogContracts21.V2.Usage.Quotas.Request.DeleteQuery(includeDescendants: includeDescendants))
    }
}
