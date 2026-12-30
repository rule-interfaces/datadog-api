public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var entity: DatadogContracts5.V2.Catalog.Entity { get }
            var kind: DatadogContracts5.V2.Catalog.Kind { get }
            var relation: DatadogContracts5.V2.Catalog.Relation { get }
        }
    }
}

extension DatadogContracts5.V2.Catalog: HTTP.Interface {}
