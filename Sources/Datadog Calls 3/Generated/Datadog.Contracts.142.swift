public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi.Run {
    public struct Artifacts: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi.Run {
    public var artifacts: Datadog.Path.V2.ModelLabApi.Run.Artifacts { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.ModelLabApi.Run.Artifacts {
    public func list(path: String? = nil) async throws(Datadog.Failure) -> Datadog.ModelLabRunArtifactsResponse {
        try await self.contract.v2.modelLabApi.runs.artifacts.list(runId: self.runId, DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.Request.ListQuery(path: path))
    }
}
