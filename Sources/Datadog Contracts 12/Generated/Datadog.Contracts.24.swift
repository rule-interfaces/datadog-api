public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GoogleChat: GoogleChat.Interface, Sendable {
        public protocol Interface {
            var organizations: DatadogContracts12.V2.Integration.GoogleChat.Organizations { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat: HTTP.Interface {}
