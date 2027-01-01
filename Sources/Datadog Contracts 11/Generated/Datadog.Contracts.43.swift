public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hygiene: Hygiene.Interface, Sendable {
        public protocol Interface {
            var actions: DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene: HTTP.Interface {}
