public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct OnCall: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var onCall: Datadog.Path.V2.OnCall { .init(contract: contract) }
}
