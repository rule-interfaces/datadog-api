public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupPolicyOverride: Sendable {
        package let contract: DatadogContracts.API
        package let orgGroupPolicyOverrideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func orgGroupPolicyOverride(_ orgGroupPolicyOverrideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.OrgGroupPolicyOverride {
        .init(contract: contract, orgGroupPolicyOverrideId: orgGroupPolicyOverrideId)
    }
}

extension Datadog.Path.V2.OrgGroupPolicyOverride {
    public func get() async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse {
        try await self.contract.v2.orgGroupPolicyOverrides.get(orgGroupPolicyOverrideId: self.orgGroupPolicyOverrideId)
    }

    public func update(data: Datadog.OrgGroupPolicyOverrideUpdateData) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse {
        try await self.contract.v2.orgGroupPolicyOverrides.update(orgGroupPolicyOverrideId: self.orgGroupPolicyOverrideId, DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgGroupPolicyOverrides.delete(orgGroupPolicyOverrideId: self.orgGroupPolicyOverrideId) }
}
