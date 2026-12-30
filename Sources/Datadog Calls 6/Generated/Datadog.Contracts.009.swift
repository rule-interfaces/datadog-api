public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupPolicy: Sendable {
        package let contract: DatadogContracts.API
        package let orgGroupPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func orgGroupPolicy(_ orgGroupPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.OrgGroupPolicy { .init(contract: contract, orgGroupPolicyId: orgGroupPolicyId) }
}

extension Datadog.Path.V2.OrgGroupPolicy {
    public func get() async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse { try await self.contract.v2.orgGroupPolicies.get(orgGroupPolicyId: self.orgGroupPolicyId) }

    public func update(data: Datadog.OrgGroupPolicyUpdateData) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse {
        try await self.contract.v2.orgGroupPolicies.update(orgGroupPolicyId: self.orgGroupPolicyId, DatadogContracts16.V2.OrgGroupPolicies.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgGroupPolicies.delete(orgGroupPolicyId: self.orgGroupPolicyId) }
}
