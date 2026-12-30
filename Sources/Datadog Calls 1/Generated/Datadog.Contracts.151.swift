import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.CodeCoverage.Commit {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage.Commit {
    public var summary: Datadog.Path.V2.CodeCoverage.Commit.Summary { .init(contract: contract) }
}

extension Datadog.Path.V2.CodeCoverage.Commit.Summary {
    public func create(data: Datadog.CommitCoverageSummaryRequestData) async throws(Datadog.Failure) -> Datadog.CoverageSummaryResponse {
        try await self.contract.v2.codeCoverage.commit.summary.create(DatadogContracts6.V2.CodeCoverage.Commit.Summary.Request.Create(data: data))
    }
}
