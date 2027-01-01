import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct AccessScopes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var accessScopes: Datadog.Path.V2.Fleet.AccessScopes { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.AccessScopes {
    public func list(pageNumber: Int64? = nil, pageSize: Int64? = nil) async throws(Datadog.Failure) -> Datadog.FleetAccessScopesResponse {
        try await self.contract.v2.fleet.accessScopes.list(DatadogContracts4.V2.Fleet.AccessScopes.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }

    public func create(data: Datadog.FleetAccessScopeCreateData) async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse {
        try await self.contract.v2.fleet.accessScopes.create(DatadogContracts4.V2.Fleet.AccessScopes.Request.Create(data: data))
    }
}
