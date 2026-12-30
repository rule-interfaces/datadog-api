public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Policy: Sendable {
        package let contract: DatadogContracts.API
        package let inbound: String
    }
}

extension Datadog.Path.V2 {
    public func policy(_ inbound: String) -> Datadog.Path.V2.Policy { .init(contract: contract, inbound: inbound) }
}

extension Datadog.Path.V2.Policy {
    public func get(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyResponse {
        try await self.contract.v2.policies.get(inbound: self.inbound, DatadogContracts16.V2.Policies.Request.GetQuery(userId: userId))
    }

    public func delete(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.policies.delete(inbound: self.inbound, DatadogContracts16.V2.Policies.Request.DeleteQuery(userId: userId))
    }
}
