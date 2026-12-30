public import Datadog_Calls_1

extension Datadog.Path.V1.Dashboard {
    public struct Lists: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Dashboard {
    public var lists: Datadog.Path.V1.Dashboard.Lists { .init(contract: contract) }
}
