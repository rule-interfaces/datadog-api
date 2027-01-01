public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.ProjectV2 {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.ProjectV2 {
    public func dataset(_ datasetId: String) -> Datadog.Path.V2.LlmObs.ProjectV2.Dataset { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}
