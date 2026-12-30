public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.Organizations.App {
    public struct NamedSpace: Sendable {
        package let contract: DatadogContracts.API
        package let domainName: String
        package let spaceDisplayName: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations.App {
    public func namedSpace(_ domainName: String, _ spaceDisplayName: String) -> Datadog.Path.V2.Integration.GoogleChat.Organizations.App.NamedSpace {
        .init(contract: contract, domainName: domainName, spaceDisplayName: spaceDisplayName)
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations.App.NamedSpace {
    public func get() async throws(Datadog.Failure) -> Datadog.GoogleChatAppNamedSpaceResponse {
        try await self.contract.v2.integration.googleChat.organizations.app.namedSpaces.get(domainName: self.domainName, spaceDisplayName: self.spaceDisplayName)
    }
}
