public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var items: DatadogContracts9.V2.Folders.Relationships.Items { get }
        }
    }
}

extension DatadogContracts9.V2.Folders.Relationships: HTTP.Interface {}
