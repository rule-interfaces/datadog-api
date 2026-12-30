public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct OrgGroups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroups: Datadog.Path.V2.OrgGroups { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroups {
    public func list(pageNumber: Int64? = nil, pageSize: Int64? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.OrgGroupListResponse {
        try await self.contract.v2.orgGroups.list(DatadogContracts16.V2.OrgGroups.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, sort: sort))
    }

    public func create(data: Datadog.OrgGroupCreateData) async throws(Datadog.Failure) -> Datadog.OrgGroupResponse {
        try await self.contract.v2.orgGroups.create(DatadogContracts16.V2.OrgGroups.Request.Create(data: data))
    }
}
