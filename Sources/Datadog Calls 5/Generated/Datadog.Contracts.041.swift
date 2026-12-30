public import Datadog_Calls_1
import Datadog_Contracts_19

extension Datadog.Path.V2.StaticAnalysis.Ai.Memory {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Memory {
    public func callAsFunction(_ id: String) -> Datadog.Path.V2.StaticAnalysis.Ai.Memory.Item { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Memory.Item {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.staticAnalysis.ai.memory.delete(id: self.id) }
}
