public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_6
public import IETF_RFC_9562

extension Datadog.Path.V2.OrgGroupMemberships {
    public struct BulkDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OrgGroupMemberships {
    public var bulkDelete: Datadog.Path.V2.OrgGroupMemberships.BulkDelete { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupMemberships.BulkDelete {
    public func callAsFunction(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, data: [Datadog.OrgGroupMembershipBulkDeleteRequestData]) async throws(Datadog.Failure) {
        try await self.contract.v2.orgGroupMemberships.bulkDelete(
            DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunctionQuery(filterOrgGroupId: filterOrgGroupId),
            DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunction(data: data)
        )
    }
}
