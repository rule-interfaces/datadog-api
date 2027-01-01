import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Cases {
    public struct Count: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var count: Datadog.Path.V2.Cases.Count { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Count {
    public func get(queryFilter: String? = nil, groupBys: String? = nil, limit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.CaseCountResponse {
        try await self.contract.v2.casesValue.count.get(DatadogContracts1.V2.CasesValue.Count.Request.GetQuery(queryFilter: queryFilter, groupBys: groupBys, limit: limit))
    }
}
