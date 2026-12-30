public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_16

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public struct Prompts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public var prompts: Datadog.Path.V2.StaticAnalysis.Ai.Prompts { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Prompts {
    public func list() async throws(Datadog.Failure) -> Datadog.AiPromptsResponse { try await self.contract.v2.staticAnalysis.ai.prompts.list() }
}
