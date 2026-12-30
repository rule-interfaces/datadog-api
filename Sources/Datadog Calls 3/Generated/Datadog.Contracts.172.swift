public import Datadog_Calls_1
public import Datadog_Contracts_15
public import Datadog_Types_5

extension Datadog.Path.V2.Oauth2 {
    public struct Register: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Oauth2 {
    public var register: Datadog.Path.V2.Oauth2.Register { .init(contract: contract) }
}

extension Datadog.Path.V2.Oauth2.Register {
    public func callAsFunction(
        clientName: String,
        redirectUris: [String],
        clientUri: String? = nil,
        grantTypes: [DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction.GrantTypes]? = nil,
        jwksUri: String? = nil,
        logoUri: String? = nil,
        policyUri: String? = nil,
        responseTypes: [String]? = nil,
        scope: String? = nil,
        tokenEndpointAuthMethod: String? = nil,
        tosUri: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OAuthClientRegistrationResponse {
        try await self.contract.v2.oauth2.register(
            DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction(
                clientName: clientName,
                redirectUris: redirectUris,
                clientUri: clientUri,
                grantTypes: grantTypes,
                jwksUri: jwksUri,
                logoUri: logoUri,
                policyUri: policyUri,
                responseTypes: responseTypes,
                scope: scope,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                tosUri: tosUri
            )
        )
    }
}
