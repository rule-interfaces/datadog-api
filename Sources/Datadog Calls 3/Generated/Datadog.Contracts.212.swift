public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupPolicySuggestions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroupPolicySuggestions: Datadog.Path.V2.OrgGroupPolicySuggestions { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupPolicySuggestions {
    public func list(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicySuggestionListResponse {
        try await self.contract.v2.orgGroupPolicySuggestions.list(DatadogContracts16.V2.OrgGroupPolicySuggestions.Request.ListQuery(filterOrgGroupId: filterOrgGroupId))
    }
}
