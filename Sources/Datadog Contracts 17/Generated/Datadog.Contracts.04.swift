public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts17.V2.Query.Scalar { get }
            var timeseries: DatadogContracts17.V2.Query.Timeseries { get }
        }
    }
}

extension DatadogContracts17.V2.Query: HTTP.Interface {}
