public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_7
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct Series: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var series: Datadog.Path.V1.Series { .init(contract: contract) }
}

extension Datadog.Path.V1.Series {
    public func create(
        series: [Datadog.Series],
        contentEncoding: DatadogContracts14.V1.Series.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted {
        try await self.contract.v1.series.create(DatadogContracts14.V1.Series.Request.CreateHeaders(contentEncoding: contentEncoding), DatadogContracts14.V1.Series.Request.Create(series: series))
    }
}
