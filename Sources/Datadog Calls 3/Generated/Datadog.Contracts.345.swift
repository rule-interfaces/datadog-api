public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.Tests.Browser {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Tests.Browser {
    public func callAsFunction(_ publicId: String) -> Datadog.Path.V2.Synthetics.Tests.Browser.Item { .init(contract: contract, publicId: publicId) }
}
