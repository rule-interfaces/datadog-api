public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.ModelLabApi.Project {
    public struct Star: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi.Project {
    public var star: Datadog.Path.V2.ModelLabApi.Project.Star { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.ModelLabApi.Project.Star {
    public func callAsFunction() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.projects.star(projectId: self.projectId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.projects.star.delete(projectId: self.projectId) }
}
