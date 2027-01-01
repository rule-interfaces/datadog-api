public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V2.Wif.Aws {
    public struct IntakeMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let intakeMappingId: String
    }
}

extension Datadog.Path.V2.Wif.Aws {
    public func intakeMapping(_ intakeMappingId: String) -> Datadog.Path.V2.Wif.Aws.IntakeMappingStep { .init(contract: contract, intakeMappingId: intakeMappingId) }
}

extension Datadog.Path.V2.Wif.Aws.IntakeMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse { try await self.contract.v2.wif.aws.intakeMapping.get(intakeMappingId: self.intakeMappingId) }

    public func update(data: Datadog.AWSCloudAuthIntakeMappingUpdateData) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse {
        try await self.contract.v2.wif.aws.intakeMapping.update(intakeMappingId: self.intakeMappingId, DatadogContracts13.V2.Wif.Aws.IntakeMapping.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.aws.intakeMapping.delete(intakeMappingId: self.intakeMappingId) }
}
