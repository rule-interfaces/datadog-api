public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct UserInvitations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var userInvitations: Datadog.Path.V2.UserInvitations { .init(contract: contract) }
}

extension Datadog.Path.V2.UserInvitations {
    public func create(data: [Datadog.UserInvitationData]) async throws(Datadog.Failure) -> Datadog.UserInvitationsResponse {
        try await self.contract.v2.userInvitations.create(DatadogContracts13.V2.UserInvitations.Request.Create(data: data))
    }
}
