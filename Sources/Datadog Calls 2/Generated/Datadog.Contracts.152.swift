public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct OpenaiAuditLogs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var openaiAuditLogs: Datadog.Path.V2.IntegrationInterfaces.OpenaiAuditLogs { .init(contract: contract) }
}
