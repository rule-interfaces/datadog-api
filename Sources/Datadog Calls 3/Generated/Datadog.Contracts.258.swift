public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16

extension Datadog.Path.V2.RateLimits.Instances {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RateLimits.Instances {
    public var summary: Datadog.Path.V2.RateLimits.Instances.Summary { .init(contract: contract) }
}

extension Datadog.Path.V2.RateLimits.Instances.Summary {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstancesSummaryListResponse { try await self.contract.v2.rateLimits.instances.summary.list() }
}
