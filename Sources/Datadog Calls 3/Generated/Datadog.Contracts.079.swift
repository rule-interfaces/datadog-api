public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Login: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var login: Datadog.Path.V2.Login { .init(contract: contract) }
}
