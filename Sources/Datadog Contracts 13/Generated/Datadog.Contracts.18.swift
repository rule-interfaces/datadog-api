public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var temporaryGrantRequests: DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests { get }
        }
    }
}

extension DatadogContracts13.V2.Usage.Admin: HTTP.Interface {}
