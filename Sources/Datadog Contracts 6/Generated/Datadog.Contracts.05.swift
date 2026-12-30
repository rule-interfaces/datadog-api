public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cloudinventoryservice: Cloudinventoryservice.Interface, Sendable {
        public protocol Interface {
            var syncconfigs: DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs { get }
        }
    }
}

extension DatadogContracts6.V2.Cloudinventoryservice: HTTP.Interface {}
