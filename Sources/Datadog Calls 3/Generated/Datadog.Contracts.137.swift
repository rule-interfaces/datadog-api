public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi.Project {
    public struct Artifacts: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi.Project {
    public var artifacts: Datadog.Path.V2.ModelLabApi.Project.Artifacts { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.ModelLabApi.Project.Artifacts {
    public func list() async throws(Datadog.Failure) -> Datadog.ModelLabProjectArtifactsResponse { try await self.contract.v2.modelLabApi.projects.artifacts.list(projectId: self.projectId) }
}
