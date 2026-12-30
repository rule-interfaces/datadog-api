import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_20
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Dem {
    public struct Journey: Sendable {
        package let contract: DatadogContracts.API
        package let journeyId: String
    }
}

extension Datadog.Path.V2.Dem {
    public func journey(_ journeyId: String) -> Datadog.Path.V2.Dem.Journey { .init(contract: contract, journeyId: journeyId) }
}

extension Datadog.Path.V2.Dem.Journey {
    public func get() async throws(Datadog.Failure) -> Datadog.DemJourneyResponse { try await self.contract.v2.dem.journeys.get(journeyId: self.journeyId) }

    public func replace(data: Datadog.DemJourneyCreateData) async throws(Datadog.Failure) -> Datadog.DemJourneyResponse {
        try await self.contract.v2.dem.journeys.replace(journeyId: self.journeyId, DatadogContracts7.V2.Dem.Journeys.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dem.journeys.delete(journeyId: self.journeyId) }

    public func variants(data: Datadog.DemVariantRequestData) async throws(Datadog.Failure) -> Datadog.DemVariantResponse {
        try await self.contract.v2.dem.journeys.variantsJourneyId(journeyId: self.journeyId, DatadogContracts7.V2.Dem.Journeys.Request.VariantsJourneyId(data: data))
    }

    public func suite(data: Datadog.DemCreateJourneyTestSuiteData) async throws(Datadog.Failure) -> Datadog.DemJourneyTestSuiteResponse {
        try await self.contract.v2.dem.journeys.suite(journeyId: self.journeyId, DatadogContracts7.V2.Dem.Journeys.Request.Suite(data: data))
    }
}
