import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public struct Journey: Sendable {
        package let contract: DatadogContracts.API
        package let journeyId: String
    }
}

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public func journey(_ journeyId: String) -> Datadog.Path.V2.Dem.Journeys.Inferred.Journey { .init(contract: contract, journeyId: journeyId) }
}

extension Datadog.Path.V2.Dem.Journeys.Inferred.Journey {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dem.journeys.inferred.ignored.delete(journeyId: self.journeyId) }
}
