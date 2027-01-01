public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var retentionFilters: DatadogContracts10.V2.Rum.Applications.Relationships.RetentionFilters { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Applications.Relationships: HTTP.Interface {}
