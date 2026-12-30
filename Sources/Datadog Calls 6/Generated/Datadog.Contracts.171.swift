public import Datadog_Calls_1

extension Datadog.Path.V1.SecurityAnalytics {
    public struct Signal: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V1.SecurityAnalytics {
    public func signal(_ signalId: String) -> Datadog.Path.V1.SecurityAnalytics.Signal { .init(contract: contract, signalId: signalId) }
}
