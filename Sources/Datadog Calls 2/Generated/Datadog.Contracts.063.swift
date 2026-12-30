public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Governance {
    public struct Detection: Sendable {
        package let contract: DatadogContracts.API
        package let detectionId: String
    }
}

extension Datadog.Path.V2.Governance {
    public func detection(_ detectionId: String) -> Datadog.Path.V2.Governance.Detection { .init(contract: contract, detectionId: detectionId) }
}

extension Datadog.Path.V2.Governance.Detection {
    public func get() async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionResponse { try await self.contract.v2.governance.detections.get(detectionId: self.detectionId) }

    public func update(data: Datadog.GovernanceControlDetectionUpdateData) async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionResponse {
        try await self.contract.v2.governance.detections.update(detectionId: self.detectionId, DatadogContracts9.V2.Governance.Detections.Request.Update(data: data))
    }
}
