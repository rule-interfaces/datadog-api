public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Dashboard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dashboard: Datadog.Path.V2.Dashboard { .init(contract: contract) }
}

extension Datadog.Path.V2.Dashboard {
    public struct Lists: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dashboard {
    public var lists: Datadog.Path.V2.Dashboard.Lists { .init(contract: contract) }
}
