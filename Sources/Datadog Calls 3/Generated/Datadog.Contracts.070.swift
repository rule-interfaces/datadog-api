public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public struct Export: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public var export: Datadog.Path.V2.LlmObs.Project.Dataset.Export { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.Export {
    public func callAsFunction(version: Int64? = nil) async throws(Datadog.Failure) -> String {
        try await self.contract.v2.llmObs.v1.datasets.export(
            projectId: self.projectId,
            datasetId: self.datasetId,
            DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery(version: version)
        )
    }
}
