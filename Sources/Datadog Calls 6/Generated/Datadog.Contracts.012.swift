public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23
public import Datadog_Types_24
public import Form

extension Datadog.Path.V2 {
    public struct PersonalAccessToken: Sendable {
        package let contract: DatadogContracts.API
        package let tokenId: String
    }
}

extension Datadog.Path.V2 {
    public func personalAccessToken(_ tokenId: String) -> Datadog.Path.V2.PersonalAccessToken { .init(contract: contract, tokenId: tokenId) }
}

extension Datadog.Path.V2.PersonalAccessToken {
    public func get(include: Datadog.Joined<String>? = nil) async throws(Datadog.Failure) -> Datadog.PersonalAccessTokenResponse {
        try await self.contract.v2.personalAccessTokens.get(tokenId: self.tokenId, DatadogContracts16.V2.PersonalAccessTokens.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.PersonalAccessTokenUpdateData) async throws(Datadog.Failure) -> Datadog.UpdatedPersonalAccessTokenResponse {
        try await self.contract.v2.personalAccessTokens.update(tokenId: self.tokenId, DatadogContracts16.V2.PersonalAccessTokens.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.personalAccessTokens.delete(tokenId: self.tokenId) }
}
