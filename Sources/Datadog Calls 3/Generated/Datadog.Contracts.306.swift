public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22

extension Datadog.Path.V2.RoutingRules {
    public struct Get: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RoutingRules {
    public var get: Datadog.Path.V2.RoutingRules.Get { .init(contract: contract) }
}

extension Datadog.Path.V2.RoutingRules.Get {
    public func callAsFunction(slug: String) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse {
        try await self.contract.v2.routingRules.get(DatadogContracts17.V2.RoutingRules.Get.RequestValues.CallAsFunctionQuery(slug: slug))
    }
}
