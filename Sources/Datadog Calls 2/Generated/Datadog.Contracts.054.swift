public import Datadog_Calls_1

extension Datadog.Path.V2.Governance {
    public struct Detections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var detections: Datadog.Path.V2.Governance.Detections { .init(contract: contract) }
}
