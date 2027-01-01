public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.ReferenceTables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            var batchRows: DatadogContracts9.V2.ReferenceTables.Queries.BatchRows { get }
        }
    }
}

extension DatadogContracts9.V2.ReferenceTables.Queries: HTTP.Interface {}
