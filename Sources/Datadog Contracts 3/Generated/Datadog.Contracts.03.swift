public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.Ddsql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var tabular: DatadogContracts3.V2.Ddsql.Query.Tabular { get }
        }
    }
}

extension DatadogContracts3.V2.Ddsql.Query: HTTP.Interface {}
