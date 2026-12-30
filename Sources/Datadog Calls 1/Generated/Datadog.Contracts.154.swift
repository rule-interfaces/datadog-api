import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_20

extension Datadog.Path.V2.CodeCoverage.Pr {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage.Pr {
    public var summary: Datadog.Path.V2.CodeCoverage.Pr.Summary { .init(contract: contract) }
}

extension Datadog.Path.V2.CodeCoverage.Pr.Summary {
    public func create(data: Datadog.PRCoverageSummaryRequestData) async throws(Datadog.Failure) -> Datadog.CoverageSummaryResponse {
        try await self.contract.v2.codeCoverage.pr.summary.create(DatadogContracts6.V2.CodeCoverage.Pr.Summary.Request.Create(data: data))
    }
}
