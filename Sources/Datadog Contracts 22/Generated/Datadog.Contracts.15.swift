public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graph: Graph.Interface, Sendable {
        public protocol Interface {
            var snapshot: DatadogContracts22.V1.Graph.Snapshot { get }
        }
    }
}

extension DatadogContracts22.V1.Graph: HTTP.Interface {}
