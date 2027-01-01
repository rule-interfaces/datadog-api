public import Datadog_Calls_1
public import Datadog_Contracts_11
public import Datadog_Types_18
public import Datadog_Types_4

extension Datadog.Path.V2 {
    public struct Series: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var series: Datadog.Path.V2.Series { .init(contract: contract) }
}

extension Datadog.Path.V2.Series {
    public func create(
        series: [Datadog.MetricSeries],
        contentEncoding: DatadogContracts11.V2.Series.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Datadog.Failure) -> Datadog.IntakePayloadAccepted {
        try await self.contract.v2.series.create(DatadogContracts11.V2.Series.Request.CreateHeaders(contentEncoding: contentEncoding), DatadogContracts11.V2.Series.Request.Create(series: series))
    }
}
