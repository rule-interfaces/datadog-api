public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import IETF_RFC_9562

extension Datadog.Path.V2.ModelLabApi.Project {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: Int64
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.ModelLabApi.Project {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.ModelLabApi.Project.User { .init(contract: contract, projectId: projectId, userId: userId) }
}

extension Datadog.Path.V2.ModelLabApi.Project.User {
    public func update() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.projects.owners.update(projectId: self.projectId, userId: self.userId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.projects.owners.delete(projectId: self.projectId, userId: self.userId) }
}
