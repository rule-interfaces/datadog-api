import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.Experiments.Results {
    public struct Refresh: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments.Results {
    public var refresh: Datadog.Path.V2.Experiments.Results.Refresh { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.Results.Refresh {
    public func callAsFunction(fullRefresh: Bool? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsRefreshExperimentResultsV2DTOArray {
        try await self.contract.v2.experiments.results.refresh(DatadogContracts3.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionQuery(fullRefresh: fullRefresh))
    }
}
