public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ddsql: Ddsql.Interface, Sendable {
        public protocol Interface {
            var query: DatadogContracts3.V2.Ddsql.Query { get }
        }
    }
}

extension DatadogContracts3.V2.Ddsql: HTTP.Interface {}
