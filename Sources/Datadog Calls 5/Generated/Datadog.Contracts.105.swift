public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics {
    public struct Test: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics {
    public func test(_ publicId: String) -> Datadog.Path.V2.Synthetics.Test { .init(contract: contract, publicId: publicId) }
}
