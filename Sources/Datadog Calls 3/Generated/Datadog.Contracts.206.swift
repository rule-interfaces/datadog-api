public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupMemberships: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroupMemberships: Datadog.Path.V2.OrgGroupMemberships { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupMemberships {
    public func list(
        filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterOrgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipListResponse {
        try await self.contract.v2.orgGroupMemberships.list(
            DatadogContracts16.V2.OrgGroupMemberships.Request.ListQuery(filterOrgGroupId: filterOrgGroupId, filterOrgUuid: filterOrgUuid, pageNumber: pageNumber, pageSize: pageSize, sort: sort)
        )
    }

    public func create(data: Datadog.OrgGroupMembershipCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.orgGroupMemberships.create(DatadogContracts16.V2.OrgGroupMemberships.Request.Create(data: data))
    }
}
