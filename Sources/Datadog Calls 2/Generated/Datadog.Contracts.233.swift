public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.Servicenow {
    public struct BusinessServices: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public var businessServices: Datadog.Path.V2.Integration.Servicenow.BusinessServices { .init(contract: contract) }
}
