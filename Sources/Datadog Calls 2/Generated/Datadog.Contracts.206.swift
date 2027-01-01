public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs {
    public struct ProjectV2: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs {
    public func projectV2(_ projectId: String) -> Datadog.Path.V2.LlmObs.ProjectV2 { .init(contract: contract, projectId: projectId) }
}
