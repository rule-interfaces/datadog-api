public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2.OnCall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var notificationChannels: DatadogContracts15.V2.OnCall.Users.NotificationChannels { get }
            var notificationRules: DatadogContracts15.V2.OnCall.Users.NotificationRules { get }
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users: HTTP.Interface {}
