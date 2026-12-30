public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signals: Signals.Interface, Sendable {
        public protocol Interface {
            var notificationRules: DatadogContracts1.V2.Security.Signals.NotificationRules { get }
        }
    }
}

extension DatadogContracts1.V2.Security.Signals: HTTP.Interface {}
