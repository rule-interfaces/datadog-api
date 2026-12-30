public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2 {
    public struct RoutingRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var routingRules: Datadog.Path.V2.RoutingRules { .init(contract: contract) }
}

extension Datadog.Path.V2.RoutingRules {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleListResponse { try await self.contract.v2.routingRules.list() }

    public func create(data: Datadog.AiGatewayRoutingRuleCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse {
        try await self.contract.v2.routingRules.create(DatadogContracts17.V2.RoutingRules.Request.Create(data: data))
    }

    public func update(slug: String, data: Datadog.AiGatewayRoutingRuleReplaceData) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse {
        try await self.contract.v2.routingRules.update(DatadogContracts17.V2.RoutingRules.Request.UpdateQuery(slug: slug), DatadogContracts17.V2.RoutingRules.Request.Update(data: data))
    }

    public func delete(slug: String, force: Bool? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.routingRules.delete(DatadogContracts17.V2.RoutingRules.Request.DeleteQuery(slug: slug, force: force))
    }
}
