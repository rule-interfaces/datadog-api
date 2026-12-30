public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_14
public import Datadog_Types_23
public import Datadog_Types_24
public import Form

extension Datadog.Path.V2.ServiceAccount {
    public struct AccessToken: Sendable {
        package let contract: DatadogContracts.API
        package let serviceAccountId: String
        package let tokenId: String
    }
}

extension Datadog.Path.V2.ServiceAccount {
    public func accessToken(_ tokenId: String) -> Datadog.Path.V2.ServiceAccount.AccessToken { .init(contract: contract, serviceAccountId: serviceAccountId, tokenId: tokenId) }
}

extension Datadog.Path.V2.ServiceAccount.AccessToken {
    public func get(include: Datadog.Joined<String>? = nil) async throws(Datadog.Failure) -> Datadog.ServiceAccessTokenResponse {
        try await self.contract.v2.serviceAccounts.accessTokens.get(
            serviceAccountId: self.serviceAccountId,
            tokenId: self.tokenId,
            DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.GetQuery(include: include)
        )
    }

    public func update(data: Datadog.ServiceAccountAccessTokenUpdateData) async throws(Datadog.Failure) -> Datadog.UpdatedServiceAccessTokenResponse {
        try await self.contract.v2.serviceAccounts.accessTokens.update(
            serviceAccountId: self.serviceAccountId,
            tokenId: self.tokenId,
            DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.serviceAccounts.accessTokens.delete(serviceAccountId: self.serviceAccountId, tokenId: self.tokenId) }
}
