public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.AccessPolicies {
    public struct Policy: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.AccessPolicies {
    public func policy(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.AccessPolicies.Policy { .init(contract: contract, pageId: pageId, policyId: policyId) }
}

extension Datadog.Path.V2.Page.AccessPolicies.Policy {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.accessPolicies.email.delete(pageId: self.pageId, policyId: self.policyId) }
}
