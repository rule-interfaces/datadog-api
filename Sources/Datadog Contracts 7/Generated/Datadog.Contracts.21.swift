public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.Ddsql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var tabular: DatadogContracts7.V2.Ddsql.Query.Tabular { get }
        }
    }
}

extension DatadogContracts7.V2.Ddsql.Query: HTTP.Interface {}
