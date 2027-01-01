public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.ProjectV2 {
    public struct Datasets: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs.ProjectV2 {
    public var datasets: Datadog.Path.V2.LlmObs.ProjectV2.Datasets { .init(contract: contract, projectId: projectId) }
}
