public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts23.V1.Monitor.Groups.Search { get }
        }
    }
}

extension DatadogContracts23.V1.Monitor.Groups: HTTP.Interface {}
