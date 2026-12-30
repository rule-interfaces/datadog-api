import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Dem.Journey {
    public struct RecommendedTests: Sendable {
        package let contract: DatadogContracts.API
        package let journeyId: String
    }
}

extension Datadog.Path.V2.Dem.Journey {
    public var recommendedTests: Datadog.Path.V2.Dem.Journey.RecommendedTests { .init(contract: contract, journeyId: journeyId) }
}

extension Datadog.Path.V2.Dem.Journey.RecommendedTests {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.DemRecommendedTestsResponse { try await self.contract.v2.dem.journeys.recommendedTests.list(journeyId: self.journeyId) }
}
