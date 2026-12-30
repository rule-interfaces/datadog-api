import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.AppBuilder {
    public struct Blueprints: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder {
    public var blueprints: Datadog.Path.V2.AppBuilder.Blueprints { .init(contract: contract) }
}

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public func list(limit: Int64? = nil, page: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListBlueprintsResponse {
        try await self.contract.v2.appBuilder.blueprints.list(DatadogContracts4.V2.AppBuilder.Blueprints.Request.ListQuery(limit: limit, page: page))
    }
}
