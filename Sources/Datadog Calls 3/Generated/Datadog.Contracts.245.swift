public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2.ProductAnalytics.Users {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Users {
    public var query: Datadog.Path.V2.ProductAnalytics.Users.Query { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Users.Query {
    public func callAsFunction(data: Datadog.QueryUsersRequestData? = nil) async throws(Datadog.Failure) -> Datadog.QueryResponse {
        try await self.contract.v2.productAnalytics.users.query(DatadogContracts16.V2.ProductAnalytics.Users.Query.RequestValues.CallAsFunction(data: data))
    }
}
