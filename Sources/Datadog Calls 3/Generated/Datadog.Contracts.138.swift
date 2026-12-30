public import Datadog_Calls_1

extension Datadog.Path.V2.ModelLabApi.Project {
    public struct Owners: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi.Project {
    public var owners: Datadog.Path.V2.ModelLabApi.Project.Owners { .init(contract: contract, projectId: projectId) }
}
