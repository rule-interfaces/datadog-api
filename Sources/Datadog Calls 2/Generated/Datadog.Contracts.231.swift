public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Servicenow: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var servicenow: Datadog.Path.V2.Integration.Servicenow { .init(contract: contract) }
}
