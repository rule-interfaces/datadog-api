public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var definitions: DatadogContracts19.V2.Services.Definitions { get }
        }
    }
}

extension DatadogContracts19.V2.Services: HTTP.Interface {}
