public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2 {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
    }
}

extension Datadog.Path.V2 {
    public func resource(_ resourceId: String) -> Datadog.Path.V2.Resource { .init(contract: contract, resourceId: resourceId) }
}

extension Datadog.Path.V2.Resource {
    public func get() async throws(Datadog.Failure) -> Datadog.RestrictionPolicyResponse { try await self.contract.v2.restrictionPolicy.get(resourceId: self.resourceId) }

    public func update(data: Datadog.RestrictionPolicy, allowSelfLockout: Bool? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionPolicyResponse {
        try await self.contract.v2.restrictionPolicy.update(
            resourceId: self.resourceId,
            DatadogContracts17.V2.RestrictionPolicy.Request.UpdateQuery(allowSelfLockout: allowSelfLockout),
            DatadogContracts17.V2.RestrictionPolicy.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.restrictionPolicy.delete(resourceId: self.resourceId) }
}
