public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var matchingSignals: DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Events: HTTP.Interface {}
