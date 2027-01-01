public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.Usage.Quota {
    public struct Pending: Sendable {
        package let contract: DatadogContracts.API
        package let quotaNamespace: String
        package let id: String
    }
}

extension Datadog.Path.V2.Usage.Quota {
    public var pending: Datadog.Path.V2.Usage.Quota.Pending { .init(contract: contract, quotaNamespace: quotaNamespace, id: id) }
}

extension Datadog.Path.V2.Usage.Quota.Pending {
    public func delete(includeDescendants: Bool? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.usage.quotas.pending.delete(
            quotaNamespace: self.quotaNamespace,
            id: self.id,
            DatadogContracts13.V2.Usage.Quotas.Pending.Request.DeleteQuery(includeDescendants: includeDescendants)
        )
    }
}
