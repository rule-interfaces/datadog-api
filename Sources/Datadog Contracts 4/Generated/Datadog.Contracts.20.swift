public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts4.V2.Folders.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var parent: DatadogContracts4.V2.Folders.Items.Relationships.Parent { get }
        }
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships: HTTP.Interface {}
