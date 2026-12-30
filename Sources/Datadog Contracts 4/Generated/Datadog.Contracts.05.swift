public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apicatalog: Apicatalog.Interface, Sendable {
        public protocol Interface {
            var api: DatadogContracts4.V2.Apicatalog.Api { get }
            var openapi: DatadogContracts4.V2.Apicatalog.Openapi { get }
        }
    }
}

extension DatadogContracts4.V2.Apicatalog: HTTP.Interface {}
