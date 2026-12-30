public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_18
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroup: Sendable {
        package let contract: DatadogContracts.API
        package let orgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func orgGroup(_ orgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.OrgGroup { .init(contract: contract, orgGroupId: orgGroupId) }
}

extension Datadog.Path.V2.OrgGroup {
    public func get() async throws(Datadog.Failure) -> Datadog.OrgGroupResponse { try await self.contract.v2.orgGroups.get(orgGroupId: self.orgGroupId) }

    public func update(data: Datadog.OrgGroupUpdateData) async throws(Datadog.Failure) -> Datadog.OrgGroupResponse {
        try await self.contract.v2.orgGroups.update(orgGroupId: self.orgGroupId, DatadogContracts16.V2.OrgGroups.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgGroups.delete(orgGroupId: self.orgGroupId) }
}
