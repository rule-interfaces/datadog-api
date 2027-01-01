public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Usage.Admin {
    public struct TemporaryGrantRequest: Sendable {
        package let contract: DatadogContracts.API
        package let requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Usage.Admin {
    public func temporaryGrantRequest(_ requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest { .init(contract: contract, requestId: requestId) }
}

extension Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest {
    public func get() async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse { try await self.contract.v2.usage.admin.temporaryGrantRequests.get(requestId: self.requestId) }

    public func decision(data: Datadog.TemporaryGrantRequestDecisionData) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse {
        try await self.contract.v2.usage.admin.temporaryGrantRequests.decision(requestId: self.requestId, DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests.Request.Decision(data: data))
    }
}
