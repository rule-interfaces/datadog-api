public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
public import Datadog_Contracts_18
public import Datadog_Types_18
import Form_IETF_RFC_4122
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Query.Timeseries {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Query.Timeseries {
    public var aggregate: Datadog.Path.V2.Rum.Query.Timeseries.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Query.Timeseries.Aggregate {
    public func get(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.TimeseriesName,
        from: Int64,
        to: Int64,
        aggregations: Datadog.Joined<DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.Aggregations>
    ) async throws(Datadog.Failure) -> Datadog.RUMTimeseriesAggregateResponse {
        try await self.contract.v2.rum.query.timeseries.aggregate.get(
            DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery(
                sessionId: sessionId,
                applicationId: applicationId,
                timeseriesName: timeseriesName,
                from: from,
                to: to,
                aggregations: aggregations
            )
        )
    }
}
