public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Github {
    public struct IntakeMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let intakeMappingId: String
    }
}

extension Datadog.Path.V2.Wif.Github {
    public func intakeMapping(_ intakeMappingId: String) -> Datadog.Path.V2.Wif.Github.IntakeMappingStep { .init(contract: contract, intakeMappingId: intakeMappingId) }
}

extension Datadog.Path.V2.Wif.Github.IntakeMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingResponse { try await self.contract.v2.wif.github.intakeMapping.get(intakeMappingId: self.intakeMappingId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.github.intakeMapping.delete(intakeMappingId: self.intakeMappingId) }
}
