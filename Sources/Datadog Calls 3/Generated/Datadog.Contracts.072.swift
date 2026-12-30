public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.Project.Dataset.Records {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.Records {
    public var delete: Datadog.Path.V2.LlmObs.Project.Dataset.Records.Delete { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.Records.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteDatasetRecordsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.datasets.records.delete(
            projectId: self.projectId,
            datasetId: self.datasetId,
            DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Delete.RequestValues.CallAsFunction(data: data)
        )
    }
}
