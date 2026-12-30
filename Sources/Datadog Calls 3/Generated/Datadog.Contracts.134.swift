public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.ModelLabApi {
    public struct Projects: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var projects: Datadog.Path.V2.ModelLabApi.Projects { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.Projects {
    public func list(
        filter: String? = nil,
        filterOwnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterTags: String? = nil,
        sort: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.ModelLabProjectsResponse {
        try await self.contract.v2.modelLabApi.projects.list(
            DatadogContracts15.V2.ModelLabApi.Projects.Request.ListQuery(filter: filter, filterOwnerId: filterOwnerId, filterTags: filterTags, sort: sort, pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
