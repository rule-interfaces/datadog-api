public import Datadog_Contracts_5
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2 {
    public struct Cases: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cases: Datadog.Path.V2.Cases { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sortField: DatadogContracts5.V2.CasesValue.Request.ListQuery.SortField? = nil,
        filter: String? = nil,
        sortAsc: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.CasesResponse {
        try await self.contract.v2.casesValue.list(
            DatadogContracts5.V2.CasesValue.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sortField: sortField, filter: filter, sortAsc: sortAsc)
        )
    }

    public func create(data: Datadog.CaseCreate) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.create(DatadogContracts5.V2.CasesValue.Request.Create(data: data))
    }
}
