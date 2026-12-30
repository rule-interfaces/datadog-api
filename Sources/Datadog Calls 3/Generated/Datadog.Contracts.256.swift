public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct RateLimits: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var rateLimits: Datadog.Path.V2.RateLimits { .init(contract: contract) }
}

extension Datadog.Path.V2.RateLimits {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitListResponse { try await self.contract.v2.rateLimits.list() }

    public func create(data: Datadog.AiGatewayRateLimitCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse {
        try await self.contract.v2.rateLimits.create(DatadogContracts17.V2.RateLimits.Request.Create(data: data))
    }
}
