public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityEntities {
    public struct Entity: Sendable {
        package let contract: DatadogContracts.API
        package let entityId: String
    }
}

extension Datadog.Path.V2.SecurityEntities {
    public func entity(_ entityId: String) -> Datadog.Path.V2.SecurityEntities.Entity { .init(contract: contract, entityId: entityId) }
}

extension Datadog.Path.V2.SecurityEntities.Entity {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityEntityRiskScoreResponse { try await self.contract.v2.securityEntities.riskScores.get(entityId: self.entityId) }
}
