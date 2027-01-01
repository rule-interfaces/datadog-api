public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Oci: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var oci: Datadog.Path.V2.Integration.Oci { .init(contract: contract) }
}
