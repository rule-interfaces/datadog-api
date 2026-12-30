public import Datadog_Calls_1
import Datadog_Contracts_16

extension Datadog.Path.V2.OrgAuthorizedClient {
    public struct UserStep: Sendable {
        package let contract: DatadogContracts.API
        package let orgAuthorizedClientId: String
        package let userId: String
    }
}

extension Datadog.Path.V2.OrgAuthorizedClient {
    public func user(_ userId: String) -> Datadog.Path.V2.OrgAuthorizedClient.UserStep { .init(contract: contract, orgAuthorizedClientId: orgAuthorizedClientId, userId: userId) }
}

extension Datadog.Path.V2.OrgAuthorizedClient.UserStep {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgAuthorizedClients.user.delete(orgAuthorizedClientId: self.orgAuthorizedClientId, userId: self.userId) }
}
