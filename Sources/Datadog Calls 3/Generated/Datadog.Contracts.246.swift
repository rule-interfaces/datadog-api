public import Datadog_Calls_1
import Datadog_Contracts_16

extension Datadog.Path.V2.ProductAnalytics {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public func user(_ userId: String) -> Datadog.Path.V2.ProductAnalytics.User { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.ProductAnalytics.User {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.productAnalytics.users.delete(userId: self.userId) }
}
