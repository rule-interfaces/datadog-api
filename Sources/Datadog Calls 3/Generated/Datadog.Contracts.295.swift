public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public struct Memory: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public var memory: Datadog.Path.V2.StaticAnalysis.Ai.Memory { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Memory {
    public func list() async throws(Datadog.Failure) -> Datadog.AiMemoryViolationResultsResponse { try await self.contract.v2.staticAnalysis.ai.memory.list() }

    public func create(data: Datadog.AiMemoryViolationResultRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysis.ai.memory.create(DatadogContracts12.V2.StaticAnalysis.Ai.Memory.Request.Create(data: data))
    }
}
