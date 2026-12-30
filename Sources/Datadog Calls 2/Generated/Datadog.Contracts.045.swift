public import Datadog_Calls_1

extension Datadog.Path.V2.Folders {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let item: String
    }
}

extension Datadog.Path.V2.Folders {
    public func item(_ item: String) -> Datadog.Path.V2.Folders.Item { .init(contract: contract, item: item) }
}
