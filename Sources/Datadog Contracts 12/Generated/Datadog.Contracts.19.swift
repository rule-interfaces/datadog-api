public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var namedSpaces: DatadogContracts12.V2.Integration.GoogleChat.Organizations.App.NamedSpaces { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.App: HTTP.Interface {}
