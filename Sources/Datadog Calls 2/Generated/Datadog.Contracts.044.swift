public import Datadog_Calls_1

extension Datadog.Path.V2.Folders {
    public struct Items: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Folders {
    public var items: Datadog.Path.V2.Folders.Items { .init(contract: contract) }
}
