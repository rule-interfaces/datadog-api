public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct UserInvitation: Sendable {
        package let contract: DatadogContracts.API
        package let userInvitationUuid: String
    }
}

extension Datadog.Path.V2 {
    public func userInvitation(_ userInvitationUuid: String) -> Datadog.Path.V2.UserInvitation { .init(contract: contract, userInvitationUuid: userInvitationUuid) }
}

extension Datadog.Path.V2.UserInvitation {
    public func get() async throws(Datadog.Failure) -> Datadog.UserInvitationResponse { try await self.contract.v2.userInvitations.get(userInvitationUuid: self.userInvitationUuid) }
}
