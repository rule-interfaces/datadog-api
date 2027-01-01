public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts9.V2.Query.Scalar { get }
            var timeseries: DatadogContracts9.V2.Query.Timeseries { get }
        }
    }
}

extension DatadogContracts9.V2.Query: HTTP.Interface {}
