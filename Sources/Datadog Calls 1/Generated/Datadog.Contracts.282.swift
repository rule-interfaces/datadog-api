import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Dem.Journeys.Suites {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys.Suites {
    public var batch: Datadog.Path.V2.Dem.Journeys.Suites.Batch { .init(contract: contract) }
}

extension Datadog.Path.V2.Dem.Journeys.Suites.Batch {
    public func create(data: Datadog.DemBatchGetJourneysData) async throws(Datadog.Failure) -> Datadog.DemJourneysListResponse {
        try await self.contract.v2.dem.journeys.suites.batch.create(DatadogContracts7.V2.Dem.Journeys.Suites.Batch.Request.Create(data: data))
    }
}
