public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupMembership: Sendable {
        package let contract: DatadogContracts.API
        package let orgGroupMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func orgGroupMembership(_ orgGroupMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.OrgGroupMembership {
        .init(contract: contract, orgGroupMembershipId: orgGroupMembershipId)
    }
}

extension Datadog.Path.V2.OrgGroupMembership {
    public func get() async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipResponse { try await self.contract.v2.orgGroupMemberships.get(orgGroupMembershipId: self.orgGroupMembershipId) }

    public func update(data: Datadog.OrgGroupMembershipUpdateData) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipResponse {
        try await self.contract.v2.orgGroupMemberships.update(orgGroupMembershipId: self.orgGroupMembershipId, DatadogContracts16.V2.OrgGroupMemberships.Request.Update(data: data))
    }

    public func delete(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) {
        try await self.contract.v2.orgGroupMemberships.delete(
            orgGroupMembershipId: self.orgGroupMembershipId,
            DatadogContracts16.V2.OrgGroupMemberships.Request.DeleteQuery(filterOrgGroupId: filterOrgGroupId)
        )
    }
}
