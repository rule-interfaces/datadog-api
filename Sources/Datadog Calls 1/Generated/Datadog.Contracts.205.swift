public import Datadog_Contracts_2
public import Datadog_Types_16

extension Datadog.Path.V2.Csm.Onboarding {
    public struct Agents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding {
    public var agents: Datadog.Path.V2.Csm.Onboarding.Agents { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Onboarding.Agents {
    public func list(
        page: Int32? = nil,
        size: Int32? = nil,
        query: String? = nil,
        orderDirection: DatadogContracts2.V2.Csm.Onboarding.Agents.Request.ListQuery.OrderDirection? = nil
    ) async throws(Datadog.Failure) -> Datadog.CsmAgentsResponse {
        try await self.contract.v2.csm.onboarding.agents.list(DatadogContracts2.V2.Csm.Onboarding.Agents.Request.ListQuery(page: page, size: size, query: query, orderDirection: orderDirection))
    }
}
