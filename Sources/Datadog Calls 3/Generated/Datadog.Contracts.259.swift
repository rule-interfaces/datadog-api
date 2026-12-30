public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16

extension Datadog.Path.V2.RateLimits {
    public struct Usage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RateLimits {
    public var usage: Datadog.Path.V2.RateLimits.Usage { .init(contract: contract) }
}

extension Datadog.Path.V2.RateLimits.Usage {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitUsageListResponse { try await self.contract.v2.rateLimits.usage.list() }
}
