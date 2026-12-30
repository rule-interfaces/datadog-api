public import Byte
public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.ModelLabApi.Artifacts {
    public struct Content: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi.Artifacts {
    public var content: Datadog.Path.V2.ModelLabApi.Artifacts.Content { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.Artifacts.Content {
    public func get(projectId: String, artifactPath: String) async throws(Datadog.Failure) -> [Byte] {
        try await self.contract.v2.modelLabApi.artifacts.content.get(DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Request.GetQuery(projectId: projectId, artifactPath: artifactPath))
    }
}
