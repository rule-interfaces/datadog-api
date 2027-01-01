public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs {
    public func project(_ projectId: String) -> Datadog.Path.V2.LlmObs.Project { .init(contract: contract, projectId: projectId) }
}
