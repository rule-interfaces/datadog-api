public import Datadog_Contracts_3
public import Datadog_Types_23
public import Form

extension Datadog.Path.V2.ErrorTracking.Ingestion {
    public struct SkipReasons: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ErrorTracking.Ingestion {
    public var skipReasons: Datadog.Path.V2.ErrorTracking.Ingestion.SkipReasons { .init(contract: contract) }
}

extension Datadog.Path.V2.ErrorTracking.Ingestion.SkipReasons {
    public func list(
        filterId: Datadog.Joined<String>? = nil,
        filterSource: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery.FilterSource>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ErrorTrackingSkipReasonsResponse {
        try await self.contract.v2.errorTracking.ingestion.skipReasons.list(DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery(filterId: filterId, filterSource: filterSource))
    }
}
