import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Ddsql.Query {
    public struct Tabular: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ddsql.Query {
    public var tabular: Datadog.Path.V2.Ddsql.Query.Tabular { .init(contract: contract) }
}

extension Datadog.Path.V2.Ddsql.Query.Tabular {
    public func callAsFunction(data: Datadog.DdsqlTabularQueryRequestData) async throws(Datadog.Failure) -> Datadog.DdsqlTabularQueryResponse {
        try await self.contract.v2.ddsql.query.tabular(DatadogContracts3.V2.Ddsql.Query.Tabular.RequestValues.CallAsFunction(data: data))
    }
}
