import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cost.ArbitraryRule {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.ArbitraryRule {
    public var status: Datadog.Path.V2.Cost.ArbitraryRule.Status { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.ArbitraryRule.Status {
    public func list() async throws(Datadog.Failure) -> Datadog.ArbitraryRuleStatusResponseArray { try await self.contract.v2.cost.arbitraryRule.status.list() }
}
