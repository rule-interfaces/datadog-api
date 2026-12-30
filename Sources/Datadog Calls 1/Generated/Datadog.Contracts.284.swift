import Datadog_Contracts_7
public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys {
    public struct Journey: Sendable {
        package let contract: DatadogContracts.API
        package let journeyId: String
    }
}

extension Datadog.Path.V2.Dem.Journeys {
    public func journey(_ journeyId: String) -> Datadog.Path.V2.Dem.Journeys.Journey { .init(contract: contract, journeyId: journeyId) }
}

extension Datadog.Path.V2.Dem.Journeys.Journey {
    public func ignore() async throws(Datadog.Failure) { try await self.contract.v2.dem.journeys.inferred.ignore(journeyId: self.journeyId) }
}
