public import Datadog_Calls_1
import Datadog_Contracts_13
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Datadog.Path.V2.LlmObs.ProjectV2.Dataset.Records {
    public struct Upload: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.ProjectV2.Dataset.Records {
    public var upload: Datadog.Path.V2.LlmObs.ProjectV2.Dataset.Records.Upload { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.ProjectV2.Dataset.Records.Upload {
    public func callAsFunction(
        deduplicate: Bool? = nil,
        overwrite: Bool? = nil,
        tags: [String]? = nil,
        includeUserData: Bool? = nil,
        file: HTTP.Body.Multipart.File? = nil
    ) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v2.datasets.records.upload(
            projectId: self.projectId,
            datasetId: self.datasetId,
            DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunctionQuery(deduplicate: deduplicate, overwrite: overwrite, tags: tags, includeUserData: includeUserData),
            DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunction(file: file)
        )
    }
}
