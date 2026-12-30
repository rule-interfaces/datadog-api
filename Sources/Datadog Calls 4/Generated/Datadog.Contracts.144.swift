public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Security.OwnershipStep {
    public struct Evidence: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
        package let ownerType: String
    }
}

extension Datadog.Path.V2.Security.OwnershipStep {
    public var evidence: Datadog.Path.V2.Security.OwnershipStep.Evidence { .init(contract: contract, resourceId: resourceId, ownerType: ownerType) }
}

extension Datadog.Path.V2.Security.OwnershipStep.Evidence {
    public func get(ifNoneMatch: String? = nil) async throws(Datadog.Failure) -> Datadog.OwnershipEvidenceResponse {
        try await self.contract.v2.security.ownership.evidence.get(
            resourceId: self.resourceId,
            ownerType: self.ownerType,
            DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders(ifNoneMatch: ifNoneMatch)
        ).body
    }

    public func getReply(
        ifNoneMatch: String? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders, Datadog.OwnershipEvidenceResponse> {
        try await self.contract.v2.security.ownership.evidence.get(
            resourceId: self.resourceId,
            ownerType: self.ownerType,
            DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders(ifNoneMatch: ifNoneMatch)
        )
    }
}
