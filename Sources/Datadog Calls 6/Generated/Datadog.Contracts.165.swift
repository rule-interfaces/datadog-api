public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1 {
    public struct Notebooks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var notebooks: Datadog.Path.V1.Notebooks { .init(contract: contract) }
}

extension Datadog.Path.V1.Notebooks {
    public func list(
        authorHandle: String? = nil,
        excludeAuthorHandle: String? = nil,
        start: Int64? = nil,
        count: Int64? = nil,
        sortField: String? = nil,
        sortDir: String? = nil,
        query: String? = nil,
        includeCells: Bool? = nil,
        isTemplate: Bool? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.NotebooksResponse {
        try await self.contract.v1.notebooks.list(
            DatadogContracts23.V1.Notebooks.Request.ListQuery(
                authorHandle: authorHandle,
                excludeAuthorHandle: excludeAuthorHandle,
                start: start,
                count: count,
                sortField: sortField,
                sortDir: sortDir,
                query: query,
                includeCells: includeCells,
                isTemplate: isTemplate,
                type: type
            )
        )
    }

    public func create(data: Datadog.NotebookCreateData) async throws(Datadog.Failure) -> Datadog.NotebookResponse {
        try await self.contract.v1.notebooks.create(DatadogContracts23.V1.Notebooks.Request.Create(data: data))
    }
}
