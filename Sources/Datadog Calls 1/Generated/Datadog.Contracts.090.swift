import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_21

extension Datadog.Path.V2.BitsAi {
    public struct Investigation: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.BitsAi {
    public func investigation(_ id: String) -> Datadog.Path.V2.BitsAi.Investigation { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.BitsAi.Investigation {
    public func get() async throws(Datadog.Failure) -> Datadog.GetInvestigationResponse { try await self.contract.v2.bitsAi.investigations.get(id: self.id) }
}
