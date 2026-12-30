public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct CodeSecurity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var codeSecurity: Datadog.Path.V2.Security.CodeSecurity { .init(contract: contract) }
}
