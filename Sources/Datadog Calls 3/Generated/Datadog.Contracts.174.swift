public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_15
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Oauth2.Client {
    public struct ScopesRestriction: Sendable {
        package let contract: DatadogContracts.API
        package let clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Oauth2.Client {
    public var scopesRestriction: Datadog.Path.V2.Oauth2.Client.ScopesRestriction { .init(contract: contract, clientUuid: clientUuid) }
}

extension Datadog.Path.V2.Oauth2.Client.ScopesRestriction {
    public func get() async throws(Datadog.Failure) -> Datadog.OAuthScopesRestrictionResponse { try await self.contract.v2.oauth2.clients.scopesRestriction.get(clientUuid: self.clientUuid) }

    public func create(data: Datadog.UpsertOAuthScopesRestrictionData) async throws(Datadog.Failure) -> Datadog.OAuthScopesRestrictionResponse {
        try await self.contract.v2.oauth2.clients.scopesRestriction.create(clientUuid: self.clientUuid, DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Request.Create(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.oauth2.clients.scopesRestriction.delete(clientUuid: self.clientUuid) }
}
