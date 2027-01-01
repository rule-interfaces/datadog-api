public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Fleet {
    public struct AccessScope: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Fleet {
    public func accessScope(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Fleet.AccessScope { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Fleet.AccessScope {
    public func get() async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse { try await self.contract.v2.fleet.accessScopes.get(id: self.id) }

    public func update(data: Datadog.FleetAccessScopeUpdateData) async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse {
        try await self.contract.v2.fleet.accessScopes.update(id: self.id, DatadogContracts4.V2.Fleet.AccessScopes.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.fleet.accessScopes.delete(id: self.id) }
}
