public import Datadog_Types

extension Datadog.Path.V2.Dashboard.Lists {
    public struct Manual: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dashboard.Lists {
    public var manual: Datadog.Path.V2.Dashboard.Lists.Manual { .init(contract: contract) }
}
