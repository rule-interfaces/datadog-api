public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts4.V2.Audit.Events { get }
        }
    }
}

extension DatadogContracts4.V2.Audit: HTTP.Interface {}
