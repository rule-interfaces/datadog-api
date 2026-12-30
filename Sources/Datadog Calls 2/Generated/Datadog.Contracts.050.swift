public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_21

extension Datadog.Path.V2 {
    public struct GlobalOrgs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var globalOrgs: Datadog.Path.V2.GlobalOrgs { .init(contract: contract) }
}

extension Datadog.Path.V2.GlobalOrgs {
    public func list(userHandle: String, pageLimit: Int32? = nil, pageCursor: String? = nil) async throws(Datadog.Failure) -> Datadog.GlobalOrgsResponse {
        try await self.contract.v2.globalOrgs.list(DatadogContracts9.V2.GlobalOrgs.Request.ListQuery(userHandle: userHandle, pageLimit: pageLimit, pageCursor: pageCursor))
    }
}
