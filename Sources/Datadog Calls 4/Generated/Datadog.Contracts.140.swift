public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_21

extension Datadog.Path.V2.Security {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Security {
    public func resource(_ resourceId: String) -> Datadog.Path.V2.Security.Resource { .init(contract: contract, resourceId: resourceId) }
}

extension Datadog.Path.V2.Security.Resource {
    public func get() async throws(Datadog.Failure) -> Datadog.OwnershipInferenceListResponse { try await self.contract.v2.security.ownership.get(resourceId: self.resourceId) }
}
