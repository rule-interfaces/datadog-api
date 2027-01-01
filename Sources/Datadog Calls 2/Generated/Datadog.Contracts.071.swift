public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.GoogleChat.Organizations {
    public struct App: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations {
    public var app: Datadog.Path.V2.Integration.GoogleChat.Organizations.App { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations.App {
    public struct NamedSpaces: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations.App {
    public var namedSpaces: Datadog.Path.V2.Integration.GoogleChat.Organizations.App.NamedSpaces { .init(contract: contract) }
}
