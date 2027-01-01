public import Datadog_Types

extension Datadog.Path.V2.Folders.Item {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let item: String
    }
}

extension Datadog.Path.V2.Folders.Item {
    public var relationships: Datadog.Path.V2.Folders.Item.Relationships { .init(contract: contract, item: item) }
}
