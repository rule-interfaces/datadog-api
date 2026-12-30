public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct RateLimit: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func rateLimit(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.RateLimit { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.RateLimit {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse { try await self.contract.v2.rateLimits.get(id: self.id) }

    public func update(data: Datadog.AiGatewayRateLimitUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse {
        try await self.contract.v2.rateLimits.update(id: self.id, DatadogContracts17.V2.RateLimits.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rateLimits.delete(id: self.id) }
}
