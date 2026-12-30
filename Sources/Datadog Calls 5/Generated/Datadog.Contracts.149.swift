public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_21
public import Datadog_Types_15
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Usage {
    public struct TemporaryGrantRequests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var temporaryGrantRequests: Datadog.Path.V2.Usage.TemporaryGrantRequests { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.TemporaryGrantRequests {
    public func list(
        filterStatus: DatadogContracts21.V2.Usage.TemporaryGrantRequests.Request.ListQuery.FilterStatus? = nil,
        pageLimit: Int64? = nil,
        pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestListResponse {
        try await self.contract.v2.usage.temporaryGrantRequests.list(
            DatadogContracts21.V2.Usage.TemporaryGrantRequests.Request.ListQuery(filterStatus: filterStatus, pageLimit: pageLimit, pageCursor: pageCursor)
        )
    }

    public func create(data: Datadog.TemporaryGrantRequestCreateData) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse {
        try await self.contract.v2.usage.temporaryGrantRequests.create(DatadogContracts21.V2.Usage.TemporaryGrantRequests.Request.Create(data: data))
    }
}
