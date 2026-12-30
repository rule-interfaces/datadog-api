public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public struct Policy: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public var policy: Datadog.Path.V2.RemoteConfig.Products.Cws.Policy { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.Policy {
    public func list() async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPoliciesListResponse { try await self.contract.v2.remoteConfig.products.cws.policy.list() }

    public func create(data: Datadog.CloudWorkloadSecurityAgentPolicyCreateData) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse {
        try await self.contract.v2.remoteConfig.products.cws.policy.create(DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Create(data: data))
    }
}
