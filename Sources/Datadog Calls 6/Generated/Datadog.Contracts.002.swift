public import Datadog_Calls_1

extension Datadog.Path.V2.OrgAuthorizedClient {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let orgAuthorizedClientId: String
    }
}

extension Datadog.Path.V2.OrgAuthorizedClient {
    public var user: Datadog.Path.V2.OrgAuthorizedClient.User { .init(contract: contract, orgAuthorizedClientId: orgAuthorizedClientId) }
}
