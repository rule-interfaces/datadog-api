public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct ConfigPolicy: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Fleet {
    public func configPolicy(_ id: String) -> Datadog.Path.V2.Fleet.ConfigPolicy { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Fleet.ConfigPolicy {
    public func get() async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2Response { try await self.contract.v2.fleet.configPolicies.get(id: self.id) }

    public func replace(data: Datadog.FleetConfigPolicyV2UpdateData) async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2WriteResponse {
        try await self.contract.v2.fleet.configPolicies.replace(id: self.id, DatadogContracts9.V2.Fleet.ConfigPolicies.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.fleet.configPolicies.delete(id: self.id) }
}
