public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Security {
    public struct OwnershipStep: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
        package let ownerType: String
    }
}

extension Datadog.Path.V2.Security {
    public func ownership(_ resourceId: String, _ ownerType: String) -> Datadog.Path.V2.Security.OwnershipStep { .init(contract: contract, resourceId: resourceId, ownerType: ownerType) }
}

extension Datadog.Path.V2.Security.OwnershipStep {
    public func get(ifNoneMatch: String? = nil) async throws(Datadog.Failure) -> Datadog.OwnershipInferenceResponse {
        try await self.contract.v2.security.ownership.get(
            resourceId: self.resourceId,
            ownerType: self.ownerType,
            DatadogContracts1.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders(ifNoneMatch: ifNoneMatch)
        ).body
    }

    public func feedback(data: Datadog.OwnershipFeedbackRequestData) async throws(Datadog.Failure) -> Datadog.OwnershipFeedbackResponse {
        try await self.contract.v2.security.ownership.feedback(resourceId: self.resourceId, ownerType: self.ownerType, DatadogContracts1.V2.Security.Ownership.Request.Feedback(data: data))
    }

    public func getReply(
        ifNoneMatch: String? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts1.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders, Datadog.OwnershipInferenceResponse> {
        try await self.contract.v2.security.ownership.get(
            resourceId: self.resourceId,
            ownerType: self.ownerType,
            DatadogContracts1.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders(ifNoneMatch: ifNoneMatch)
        )
    }
}
