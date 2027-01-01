public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            var sendNotificationPreview: DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules: HTTP.Interface {}
