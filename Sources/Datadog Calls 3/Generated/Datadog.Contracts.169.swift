public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_5

extension Datadog.Path.V2.Oauth2.WellKnown {
    public struct OpenidConfiguration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Oauth2.WellKnown {
    public var openidConfiguration: Datadog.Path.V2.Oauth2.WellKnown.OpenidConfiguration { .init(contract: contract) }
}

extension Datadog.Path.V2.Oauth2.WellKnown.OpenidConfiguration {
    public func get() async throws(Datadog.Failure) -> Datadog.OIDCDiscoveryDocument { try await self.contract.v2.oauth2.wellKnown.openidConfiguration.get() }
}
