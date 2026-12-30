public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct OrgGroupPolicyOverrides: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroupPolicyOverrides: Datadog.Path.V2.OrgGroupPolicyOverrides { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupPolicyOverrides {
    public func list(
        filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        filterPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideListResponse {
        try await self.contract.v2.orgGroupPolicyOverrides.list(
            DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.ListQuery(filterOrgGroupId: filterOrgGroupId, filterPolicyId: filterPolicyId, pageNumber: pageNumber, pageSize: pageSize, sort: sort)
        )
    }

    public func create(data: Datadog.OrgGroupPolicyOverrideCreateData) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse {
        try await self.contract.v2.orgGroupPolicyOverrides.create(DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Create(data: data))
    }
}
