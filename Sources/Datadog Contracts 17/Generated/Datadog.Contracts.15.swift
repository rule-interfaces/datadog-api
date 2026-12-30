public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReferenceTables: ReferenceTables.Interface, Sendable {
        public protocol Interface {
            var queries: DatadogContracts17.V2.ReferenceTables.Queries { get }
            var tables: DatadogContracts17.V2.ReferenceTables.Tables { get }
            var uploads: DatadogContracts17.V2.ReferenceTables.Uploads { get }
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables: HTTP.Interface {}
