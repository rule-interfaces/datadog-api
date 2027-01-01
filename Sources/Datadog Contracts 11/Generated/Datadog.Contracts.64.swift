public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignalGrouping: SignalGrouping.Interface, Sendable {
        public protocol Interface {
            var strategies: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping: HTTP.Interface {}
