import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_12

extension Datadog.Path.V2.Actions {
    public struct AppKeyRegistrations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Actions {
    public var appKeyRegistrations: Datadog.Path.V2.Actions.AppKeyRegistrations { .init(contract: contract) }
}

extension Datadog.Path.V2.Actions.AppKeyRegistrations {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListAppKeyRegistrationsResponse {
        try await self.contract.v2.actions.appKeyRegistrations.list(DatadogContracts1.V2.Actions.AppKeyRegistrations.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }
}
