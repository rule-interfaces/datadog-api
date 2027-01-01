import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.Dem {
    public struct Journeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem {
    public var journeys: Datadog.Path.V2.Dem.Journeys { .init(contract: contract) }
}

extension Datadog.Path.V2.Dem.Journeys {
    public func create(data: Datadog.DemJourneyCreateData) async throws(Datadog.Failure) -> Datadog.DemJourneyResponse {
        try await self.contract.v2.dem.journeys.create(DatadogContracts3.V2.Dem.Journeys.Request.Create(data: data))
    }
}
