public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.ProductAnalytics.Users {
    public struct EventFilteredQuery: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Users {
    public var eventFilteredQuery: Datadog.Path.V2.ProductAnalytics.Users.EventFilteredQuery { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Users.EventFilteredQuery {
    public func callAsFunction(data: Datadog.QueryEventFilteredUsersRequestData? = nil) async throws(Datadog.Failure) -> Datadog.QueryResponse {
        try await self.contract.v2.productAnalytics.users.eventFilteredQuery(DatadogContracts16.V2.ProductAnalytics.Users.EventFilteredQuery.RequestValues.CallAsFunction(data: data))
    }
}
