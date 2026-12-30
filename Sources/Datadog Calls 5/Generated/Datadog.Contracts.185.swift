public import Datadog_Calls_1
import Datadog_Contracts_21

extension Datadog.Path.V2 {
    public struct Workflows: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var workflows: Datadog.Path.V2.Workflows { .init(contract: contract) }
}

extension Datadog.Path.V2.Workflows {
    public func list(
        limit: Int64? = nil,
        page: Int64? = nil,
        sort: String? = nil,
        filterQuery: String? = nil,
        filterSearch: String? = nil,
        filterTriggerIds: [String]? = nil,
        filterIncludeUnpublished: Bool? = nil,
        filterIncludeSpecs: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListWorkflowsResponse {
        try await self.contract.v2.workflows.list(
            DatadogContracts21.V2.Workflows.Request.ListQuery(
                limit: limit,
                page: page,
                sort: sort,
                filterQuery: filterQuery,
                filterSearch: filterSearch,
                filterTriggerIds: filterTriggerIds,
                filterIncludeUnpublished: filterIncludeUnpublished,
                filterIncludeSpecs: filterIncludeSpecs
            )
        )
    }

    public func create(data: Datadog.WorkflowData) async throws(Datadog.Failure) -> Datadog.CreateWorkflowResponse {
        try await self.contract.v2.workflows.create(DatadogContracts21.V2.Workflows.Request.Create(data: data))
    }
}
