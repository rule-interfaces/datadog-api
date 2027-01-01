public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.ProjectV2.Dataset {
    public struct Records: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.ProjectV2.Dataset {
    public var records: Datadog.Path.V2.LlmObs.ProjectV2.Dataset.Records { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}
