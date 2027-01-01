public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct TimeseriesAnomalyInvestigations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var timeseriesAnomalyInvestigations: Datadog.Path.V2.TimeseriesAnomalyInvestigations { .init(contract: contract) }
}

extension Datadog.Path.V2.TimeseriesAnomalyInvestigations {
    public func create(data: Datadog.TimeseriesAnomalyInvestigationRequestData) async throws(Datadog.Failure) -> Datadog.TimeseriesAnomalyInvestigationResponse {
        try await self.contract.v2.timeseriesAnomalyInvestigations.create(DatadogContracts13.V2.TimeseriesAnomalyInvestigations.Request.Create(data: data))
    }
}
