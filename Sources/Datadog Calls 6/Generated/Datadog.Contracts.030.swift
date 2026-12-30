public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import IETF_RFC_9562

extension Datadog.Path.V2.RateLimit.Instances {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.RateLimit.Instances {
    public var summary: Datadog.Path.V2.RateLimit.Instances.Summary { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.RateLimit.Instances.Summary {
    public func get(splitDim: [String]? = nil) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstancesSummaryResponse {
        try await self.contract.v2.rateLimits.instances.summary.get(id: self.id, DatadogContracts17.V2.RateLimits.Instances.Summary.Request.GetQuery(splitDim: splitDim))
    }
}
