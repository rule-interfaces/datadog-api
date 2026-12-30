import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.Ddsql.Query.Tabular {
    public struct Fetch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ddsql.Query.Tabular {
    public var fetch: Datadog.Path.V2.Ddsql.Query.Tabular.Fetch { .init(contract: contract) }
}

extension Datadog.Path.V2.Ddsql.Query.Tabular.Fetch {
    public func callAsFunction(data: Datadog.DdsqlTabularQueryFetchRequestData) async throws(Datadog.Failure) -> Datadog.DdsqlTabularQueryResponse {
        try await self.contract.v2.ddsql.query.tabular.fetch(DatadogContracts7.V2.Ddsql.Query.Tabular.Fetch.RequestValues.CallAsFunction(data: data))
    }
}
