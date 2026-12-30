public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct ConfigPolicies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var configPolicies: Datadog.Path.V2.Fleet.ConfigPolicies { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.ConfigPolicies {
    public func list() async throws(Datadog.Failure) -> Datadog.FleetConfigPoliciesV2Response { try await self.contract.v2.fleet.configPolicies.list() }

    public func create(data: Datadog.FleetConfigPolicyV2CreateData) async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2WriteResponse {
        try await self.contract.v2.fleet.configPolicies.create(DatadogContracts9.V2.Fleet.ConfigPolicies.Request.Create(data: data))
    }
}
