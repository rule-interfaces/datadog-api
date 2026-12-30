public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupPolicies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroupPolicies: Datadog.Path.V2.OrgGroupPolicies { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupPolicies {
    public func list(
        filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        filterPolicyName: String? = nil,
        filterPolicyType: DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery.FilterPolicyType? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyListResponse {
        try await self.contract.v2.orgGroupPolicies.list(
            DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery(
                filterOrgGroupId: filterOrgGroupId,
                filterPolicyName: filterPolicyName,
                filterPolicyType: filterPolicyType,
                pageNumber: pageNumber,
                pageSize: pageSize,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.OrgGroupPolicyCreateData) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse {
        try await self.contract.v2.orgGroupPolicies.create(DatadogContracts16.V2.OrgGroupPolicies.Request.Create(data: data))
    }
}
