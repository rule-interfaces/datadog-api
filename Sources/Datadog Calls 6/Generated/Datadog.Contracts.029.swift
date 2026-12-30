public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_17
public import Datadog_Types_16
public import IETF_RFC_9562

extension Datadog.Path.V2.RateLimit {
    public struct Instances: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.RateLimit {
    public var instances: Datadog.Path.V2.RateLimit.Instances { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.RateLimit.Instances {
    public func list(
        splitDim: [String]? = nil,
        sort: DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery.Sort? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstanceListResponse {
        try await self.contract.v2.rateLimits.instances.list(id: self.id, DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery(splitDim: splitDim, sort: sort, limit: limit, offset: offset))
    }
}
