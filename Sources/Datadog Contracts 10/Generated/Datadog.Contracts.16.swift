public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Idp: Idp.Interface, Sendable {
        public protocol Interface {
            var entityIntegrations: DatadogContracts10.V2.Idp.EntityIntegrations { get }
        }
    }
}

extension DatadogContracts10.V2.Idp: HTTP.Interface {}
