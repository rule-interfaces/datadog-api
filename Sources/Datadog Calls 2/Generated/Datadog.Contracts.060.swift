public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11
public import Datadog_Types_24

extension Datadog.Path.V2.Governance {
    public struct DetectionType: Sendable {
        package let contract: DatadogContracts.API
        package let detectionType: String
    }
}

extension Datadog.Path.V2.Governance {
    public func detectionType(_ detectionType: String) -> Datadog.Path.V2.Governance.DetectionType { .init(contract: contract, detectionType: detectionType) }
}

extension Datadog.Path.V2.Governance.DetectionType {
    public func get() async throws(Datadog.Failure) -> Datadog.GovernanceControlResponse { try await self.contract.v2.governance.control.get(detectionType: self.detectionType) }

    public func update(data: Datadog.GovernanceControlUpdateData) async throws(Datadog.Failure) -> Datadog.GovernanceControlResponse {
        try await self.contract.v2.governance.control.update(detectionType: self.detectionType, DatadogContracts9.V2.Governance.Control.Request.Update(data: data))
    }
}
