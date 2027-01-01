public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_24

extension Datadog.Path.V2.Query {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Query {
    public var timeseries: Datadog.Path.V2.Query.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.Query.Timeseries {
    public func callAsFunction(data: Datadog.TimeseriesFormulaRequest) async throws(Datadog.Failure) -> Datadog.TimeseriesFormulaQueryResponse {
        try await self.contract.v2.query.timeseries(DatadogContracts9.V2.Query.Timeseries.RequestValues.CallAsFunction(data: data))
    }
}
