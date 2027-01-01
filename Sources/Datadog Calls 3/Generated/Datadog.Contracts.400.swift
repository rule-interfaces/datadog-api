public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.Usage {
    public struct ProjectedCost: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var projectedCost: Datadog.Path.V2.Usage.ProjectedCost { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.ProjectedCost {
    public func list(view: String? = nil, includeConnectedAccounts: Bool? = nil) async throws(Datadog.Failure) -> Datadog.ProjectedCostResponse {
        try await self.contract.v2.usage.projectedCost.list(DatadogContracts13.V2.Usage.ProjectedCost.Request.ListQuery(view: view, includeConnectedAccounts: includeConnectedAccounts))
    }
}
