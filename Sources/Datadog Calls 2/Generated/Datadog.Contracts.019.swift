public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_17

extension Datadog.Path.V2.FeatureFlags {
    public struct Environments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public var environments: Datadog.Path.V2.FeatureFlags.Environments { .init(contract: contract) }
}

extension Datadog.Path.V2.FeatureFlags.Environments {
    public func list(name: String? = nil, key: String? = nil, ddEnv: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListEnvironmentsResponse {
        try await self.contract.v2.featureFlags.environments.list(DatadogContracts9.V2.FeatureFlags.Environments.Request.ListQuery(name: name, key: key, ddEnv: ddEnv, limit: limit, offset: offset))
    }

    public func create(data: Datadog.CreateEnvironmentData) async throws(Datadog.Failure) -> Datadog.EnvironmentResponse {
        try await self.contract.v2.featureFlags.environments.create(DatadogContracts9.V2.FeatureFlags.Environments.Request.Create(data: data))
    }
}
