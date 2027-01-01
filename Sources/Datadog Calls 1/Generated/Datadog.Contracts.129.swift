public import Datadog_Types

extension Datadog.Path.V2 {
    public struct CloudIntegration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cloudIntegration: Datadog.Path.V2.CloudIntegration { .init(contract: contract) }
}

extension Datadog.Path.V2 {
    public struct CloudSecurityManagement: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cloudSecurityManagement: Datadog.Path.V2.CloudSecurityManagement { .init(contract: contract) }
}
