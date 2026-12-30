public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_20

extension Datadog.Path.V2.RoutingRules {
    public struct Deletion: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RoutingRules {
    public var deletion: Datadog.Path.V2.RoutingRules.Deletion { .init(contract: contract) }
}

extension Datadog.Path.V2.RoutingRules.Deletion {
    public func get(slug: String) async throws(Datadog.Failure) -> Datadog.AiGatewayDeletionReviewResponse {
        try await self.contract.v2.routingRules.deletion.get(DatadogContracts17.V2.RoutingRules.Deletion.Request.GetQuery(slug: slug))
    }

    public func delete(slug: String, version: String) async throws(Datadog.Failure) {
        try await self.contract.v2.routingRules.deletion.delete(DatadogContracts17.V2.RoutingRules.Deletion.Request.DeleteQuery(slug: slug, version: version))
    }
}
