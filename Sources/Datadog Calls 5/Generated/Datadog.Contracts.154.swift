public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Usage {
    public struct TemporaryGrantRequest: Sendable {
        package let contract: DatadogContracts.API
        package let requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Usage {
    public func temporaryGrantRequest(_ requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Usage.TemporaryGrantRequest { .init(contract: contract, requestId: requestId) }
}

extension Datadog.Path.V2.Usage.TemporaryGrantRequest {
    public func get() async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse { try await self.contract.v2.usage.temporaryGrantRequests.get(requestId: self.requestId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.usage.temporaryGrantRequests.delete(requestId: self.requestId) }
}
