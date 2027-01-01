import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9

extension Datadog.Path.V2.CodeCoverage.Branch {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage.Branch {
    public var summary: Datadog.Path.V2.CodeCoverage.Branch.Summary { .init(contract: contract) }
}

extension Datadog.Path.V2.CodeCoverage.Branch.Summary {
    public func create(data: Datadog.BranchCoverageSummaryRequestData) async throws(Datadog.Failure) -> Datadog.CoverageSummaryResponse {
        try await self.contract.v2.codeCoverage.branch.summary.create(DatadogContracts2.V2.CodeCoverage.Branch.Summary.Request.Create(data: data))
    }
}
