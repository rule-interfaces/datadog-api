public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignalGrouping: SignalGrouping.Interface, Sendable {
        public protocol Interface {
            var strategies: DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies { get }
        }
    }
}

extension DatadogContracts3.V2.SecurityMonitoring.SignalGrouping: HTTP.Interface {}
