public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Usage {
    public struct QuotaNamespace: Sendable {
        package let contract: DatadogContracts.API
        package let quotaNamespace: String
    }
}

extension Datadog.Path.V2.Usage {
    public func quotaNamespace(_ quotaNamespace: String) -> Datadog.Path.V2.Usage.QuotaNamespace { .init(contract: contract, quotaNamespace: quotaNamespace) }
}

extension Datadog.Path.V2.Usage.QuotaNamespace {
    public func get(includeDescendants: Bool? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.UsageQuotasListResponse {
        try await self.contract.v2.usage.quotas.get(
            quotaNamespace: self.quotaNamespace,
            DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceQuery(includeDescendants: includeDescendants, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }

    public func update(data: [Datadog.UsageQuotaCreateData], includeDescendants: Bool? = nil, createOnly: Bool? = nil) async throws(Datadog.Failure) -> Datadog.UsageQuotasBulkResponse {
        try await self.contract.v2.usage.quotas.update(
            quotaNamespace: self.quotaNamespace,
            DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery2(includeDescendants: includeDescendants, createOnly: createOnly),
            DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery(data: data)
        )
    }
}
