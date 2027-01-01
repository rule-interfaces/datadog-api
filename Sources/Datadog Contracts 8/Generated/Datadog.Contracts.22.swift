public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monitor: Monitor.Interface, Sendable {
        public protocol Interface {
            var notificationRule: DatadogContracts8.V2.Monitor.NotificationRule { get }
            var policy: DatadogContracts8.V2.Monitor.Policy { get }
            var template: DatadogContracts8.V2.Monitor.Template { get }
            var downtimeMatches: DatadogContracts8.V2.Monitor.DowntimeMatches { get }
        }
    }
}

extension DatadogContracts8.V2.Monitor: HTTP.Interface {}
