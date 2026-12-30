public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public var notificationRules: Datadog.Path.V2.SecurityMonitoring.Configuration.NotificationRules { .init(contract: contract) }
}
