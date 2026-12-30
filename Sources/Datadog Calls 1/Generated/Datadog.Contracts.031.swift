public import Datadog_Contracts_3
public import Datadog_Types_20

extension Datadog.Path.V2.Agenthealth.Resource {
    public struct Issues: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Agenthealth.Resource {
    public var issues: Datadog.Path.V2.Agenthealth.Resource.Issues { .init(contract: contract, resourceId: resourceId) }
}

extension Datadog.Path.V2.Agenthealth.Resource.Issues {
    public func list(agentType: DatadogContracts3.V2.Agenthealth.Hosts.Issues.Request.ListQuery.AgentType? = nil) async throws(Datadog.Failure) -> Datadog.AgentHealthHostIssuesResponse {
        try await self.contract.v2.agenthealth.hosts.issues.list(resourceId: self.resourceId, DatadogContracts3.V2.Agenthealth.Hosts.Issues.Request.ListQuery(agentType: agentType))
    }
}
