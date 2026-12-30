import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_15

extension Datadog.Path.V2.CostByTag {
    public struct ActiveBillingDimensions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CostByTag {
    public var activeBillingDimensions: Datadog.Path.V2.CostByTag.ActiveBillingDimensions { .init(contract: contract) }
}

extension Datadog.Path.V2.CostByTag.ActiveBillingDimensions {
    public func get() async throws(Datadog.Failure) -> Datadog.ActiveBillingDimensionsResponse { try await self.contract.v2.costByTag.activeBillingDimensions.get() }
}
