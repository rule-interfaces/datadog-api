public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct ContentPack: Sendable {
        package let contract: DatadogContracts.API
        package let contentPackId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func contentPack(_ contentPackId: String) -> Datadog.Path.V2.SecurityMonitoring.ContentPack { .init(contract: contract, contentPackId: contentPackId) }
}
