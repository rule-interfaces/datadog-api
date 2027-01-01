public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct WebIntegration: Sendable {
        package let contract: DatadogContracts.API
        package let integrationName: String
    }
}

extension Datadog.Path.V2 {
    public func webIntegration(_ integrationName: String) -> Datadog.Path.V2.WebIntegration { .init(contract: contract, integrationName: integrationName) }
}
