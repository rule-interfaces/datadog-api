public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_12
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi {
    public struct Run: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public func run(_ runId: Int64) -> Datadog.Path.V2.ModelLabApi.Run { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.ModelLabApi.Run {
    public func get() async throws(Datadog.Failure) -> Datadog.ModelLabRunResponse { try await self.contract.v2.modelLabApi.runs.get(runId: self.runId) }

    public func update(data: Datadog.ModelLabRunUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.ModelLabRunResponse {
        try await self.contract.v2.modelLabApi.runs.update(runId: self.runId, DatadogContracts15.V2.ModelLabApi.Runs.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.runs.delete(runId: self.runId) }
}
