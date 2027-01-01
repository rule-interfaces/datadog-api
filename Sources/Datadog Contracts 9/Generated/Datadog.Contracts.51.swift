public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReferenceTables: ReferenceTables.Interface, Sendable {
        public protocol Interface {
            var queries: DatadogContracts9.V2.ReferenceTables.Queries { get }
            var tables: DatadogContracts9.V2.ReferenceTables.Tables { get }
            var uploads: DatadogContracts9.V2.ReferenceTables.Uploads { get }
        }
    }
}

extension DatadogContracts9.V2.ReferenceTables: HTTP.Interface {}
