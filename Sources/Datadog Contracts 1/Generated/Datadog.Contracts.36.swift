public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apm: Apm.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts1.V2.Apm.Config { get }
            var services: DatadogContracts1.V2.Apm.Services { get }
        }
    }
}

extension DatadogContracts1.V2.Apm: HTTP.Interface {}
