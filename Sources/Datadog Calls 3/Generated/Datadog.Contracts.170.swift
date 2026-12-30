public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.Oauth2.WellKnown {
    public struct Sites: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Oauth2.WellKnown {
    public var sites: Datadog.Path.V2.Oauth2.WellKnown.Sites { .init(contract: contract) }
}

extension Datadog.Path.V2.Oauth2.WellKnown.Sites {
    public func get() async throws(Datadog.Failure) -> Datadog.OAuth2WellKnownSitesResponse { try await self.contract.v2.oauth2.wellKnown.sites.get() }
}
