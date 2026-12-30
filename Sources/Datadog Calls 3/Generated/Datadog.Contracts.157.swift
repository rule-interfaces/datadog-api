public import Datadog_Calls_1

extension Datadog.Path.V2.Ndm.Tags {
    public struct Devices: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ndm.Tags {
    public var devices: Datadog.Path.V2.Ndm.Tags.Devices { .init(contract: contract) }
}
