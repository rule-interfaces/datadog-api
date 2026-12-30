public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_20
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Policies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var policies: Datadog.Path.V2.Policies { .init(contract: contract) }
}

extension Datadog.Path.V2.Policies {
    public func list(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyListResponse {
        try await self.contract.v2.policies.list(DatadogContracts16.V2.Policies.Request.ListQuery(userId: userId))
    }

    public func create(data: Datadog.AiGatewayPolicyRequestData, userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyResponse {
        try await self.contract.v2.policies.create(DatadogContracts16.V2.Policies.Request.CreateQuery(userId: userId), DatadogContracts16.V2.Policies.Request.Create(data: data))
    }
}
