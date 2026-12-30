public import Datadog_Contracts_7
public import Datadog_Types_24

extension Datadog.Path.V2.ErrorTracking.Ingestion {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ErrorTracking.Ingestion {
    public var summary: Datadog.Path.V2.ErrorTracking.Ingestion.Summary { .init(contract: contract) }
}

extension Datadog.Path.V2.ErrorTracking.Ingestion.Summary {
    public func get(
        filterFrom: Int64,
        filterTo: Int64,
        filterQuery: String? = nil,
        filterSource: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery.FilterSource>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ErrorTrackingIngestionSummaryResponse {
        try await self.contract.v2.errorTracking.ingestion.summary.get(
            DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery(filterFrom: filterFrom, filterTo: filterTo, filterQuery: filterQuery, filterSource: filterSource)
        )
    }
}
