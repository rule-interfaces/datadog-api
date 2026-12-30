public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
public import Datadog_Contracts_18
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Query {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Query {
    public var timeseries: Datadog.Path.V2.Rum.Query.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Query.Timeseries {
    public func get(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery.TimeseriesName,
        from: Int64,
        to: Int64
    ) async throws(Datadog.Failure) -> Datadog.RUMTimeseriesResponse {
        try await self.contract.v2.rum.query.timeseries.get(
            DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery(sessionId: sessionId, applicationId: applicationId, timeseriesName: timeseriesName, from: from, to: to)
        )
    }
}
