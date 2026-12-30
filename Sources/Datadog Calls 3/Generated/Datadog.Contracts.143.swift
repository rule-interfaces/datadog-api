public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.ModelLabApi.Run {
    public struct Pin: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi.Run {
    public var pin: Datadog.Path.V2.ModelLabApi.Run.Pin { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.ModelLabApi.Run.Pin {
    public func callAsFunction() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.runs.pin(runId: self.runId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.modelLabApi.runs.pin.delete(runId: self.runId) }
}
