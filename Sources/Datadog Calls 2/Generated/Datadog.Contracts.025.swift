public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_15
public import Datadog_Types_16
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags {
    public struct Environment: Sendable {
        package let contract: DatadogContracts.API
        package let environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public func environment(_ environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlags.Environment { .init(contract: contract, environmentId: environmentId) }
}

extension Datadog.Path.V2.FeatureFlags.Environment {
    public func get() async throws(Datadog.Failure) -> Datadog.EnvironmentResponse { try await self.contract.v2.featureFlags.environments.get(environmentId: self.environmentId) }

    public func update(data: Datadog.UpdateEnvironmentData) async throws(Datadog.Failure) -> Datadog.EnvironmentResponse {
        try await self.contract.v2.featureFlags.environments.update(environmentId: self.environmentId, DatadogContracts9.V2.FeatureFlags.Environments.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.featureFlags.environments.delete(environmentId: self.environmentId) }
}
