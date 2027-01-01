public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.Servicenow {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public var users: Datadog.Path.V2.Integration.Servicenow.Users { .init(contract: contract) }
}
