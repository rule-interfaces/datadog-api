public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts1.V2.Audit.Events { get }
        }
    }
}

extension DatadogContracts1.V2.Audit: HTTP.Interface {}
