public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts23.V1.Logs.Config { get }
        }
    }
}

extension DatadogContracts23.V1.Logs: HTTP.Interface {}
