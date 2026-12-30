public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_1
public import Datadog_Types_16

extension Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents {
    public var search: Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search {
    public func callAsFunction(
        filter: Datadog.CSMThreatsAgentEventsQueryFilter? = nil,
        options: Datadog.CSMThreatsAgentEventsQueryOptions? = nil,
        page: Datadog.CSMThreatsAgentEventsQueryPageOptions? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CSMThreatsAgentEventsResponse {
        try await self.contract.v2.securityMonitoring.cloudWorkloadSecurity.agentEvents.search(
            DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort)
        )
    }
}
