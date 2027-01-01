import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Governance {
    public struct Insights: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var insights: Datadog.Path.V2.Governance.Insights { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.Insights {
    public func list(filterProduct: [String]? = nil) async throws(Datadog.Failure) -> Datadog.GovernanceInsightsResponse {
        try await self.contract.v2.governance.insights.list(DatadogContracts4.V2.Governance.Insights.Request.ListQuery(filterProduct: filterProduct))
    }
}
