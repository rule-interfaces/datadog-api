import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_20

extension Datadog.Path.V2.CodeCoverage {
    public struct Files: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CodeCoverage {
    public var files: Datadog.Path.V2.CodeCoverage.Files { .init(contract: contract) }
}

extension Datadog.Path.V2.CodeCoverage.Files {
    public func create(data: Datadog.FilesCoverageRequestData) async throws(Datadog.Failure) -> Datadog.FilesCoverageResponse {
        try await self.contract.v2.codeCoverage.files.create(DatadogContracts2.V2.CodeCoverage.Files.Request.Create(data: data))
    }
}
