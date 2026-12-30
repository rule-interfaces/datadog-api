public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var enrichment: DatadogContracts20.V2.Tags.Enrichment { get }
        }
    }
}

extension DatadogContracts20.V2.Tags: HTTP.Interface {}
