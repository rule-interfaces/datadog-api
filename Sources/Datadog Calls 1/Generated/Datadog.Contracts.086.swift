import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_16

extension Datadog.Path.V2.Audit.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Audit.Events {
    public var search: Datadog.Path.V2.Audit.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Audit.Events.Search {
    public func callAsFunction(
        filter: Datadog.AuditLogsQueryFilter? = nil,
        options: Datadog.AuditLogsQueryOptions? = nil,
        page: Datadog.AuditLogsQueryPageOptions? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.AuditLogsEventsResponse {
        try await self.contract.v2.audit.events.search(DatadogContracts4.V2.Audit.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
