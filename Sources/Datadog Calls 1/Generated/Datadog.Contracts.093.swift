import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cases {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var aggregate: Datadog.Path.V2.Cases.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Aggregate {
    public func callAsFunction(data: Datadog.CaseAggregateRequestData, from: Int64? = nil, to: Int64? = nil) async throws(Datadog.Failure) -> Datadog.CaseAggregateResponse {
        try await self.contract.v2.casesValue.aggregate(
            DatadogContracts5.V2.CasesValue.Aggregate.RequestValues.CallAsFunctionQuery(from: from, to: to),
            DatadogContracts5.V2.CasesValue.Aggregate.RequestValues.CallAsFunction(data: data)
        )
    }
}
