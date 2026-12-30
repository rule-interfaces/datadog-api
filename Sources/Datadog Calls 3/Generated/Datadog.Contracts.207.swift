public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.OrgGroupMemberships {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OrgGroupMemberships {
    public var bulk: Datadog.Path.V2.OrgGroupMemberships.Bulk { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupMemberships.Bulk {
    public func update(data: Datadog.OrgGroupMembershipBulkUpdateData) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipListResponse {
        try await self.contract.v2.orgGroupMemberships.bulk.update(DatadogContracts16.V2.OrgGroupMemberships.Bulk.Request.Update(data: data))
    }
}
