public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest {
    public struct Grant: Sendable {
        package let contract: DatadogContracts.API
        package let requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest {
    public var grant: Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest.Grant { .init(contract: contract, requestId: requestId) }
}

extension Datadog.Path.V2.Usage.Admin.TemporaryGrantRequest.Grant {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.usage.admin.temporaryGrantRequests.grant.delete(requestId: self.requestId) }
}
