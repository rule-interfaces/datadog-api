public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Security: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var security: Datadog.Path.V2.Security { .init(contract: contract) }
}

extension Datadog.Path.V2.Security {
    public struct ApplicationSecurity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var applicationSecurity: Datadog.Path.V2.Security.ApplicationSecurity { .init(contract: contract) }
}
