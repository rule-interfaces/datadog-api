public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_13
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Usage.Admin {
    public struct TemporaryGrantRequests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage.Admin {
    public var temporaryGrantRequests: Datadog.Path.V2.Usage.Admin.TemporaryGrantRequests { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.Admin.TemporaryGrantRequests {
    public func list(
        filterStatus: DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery.FilterStatus? = nil,
        pageLimit: Int64? = nil,
        pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterRequestedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestListResponse {
        try await self.contract.v2.usage.admin.temporaryGrantRequests.list(
            DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery(
                filterStatus: filterStatus,
                pageLimit: pageLimit,
                pageCursor: pageCursor,
                filterRequestedByUserId: filterRequestedByUserId
            )
        )
    }
}
