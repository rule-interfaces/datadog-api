public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ndm: Ndm.Interface, Sendable {
        public protocol Interface {
            var devices: DatadogContracts8.V2.Ndm.Devices { get }
            var interfaces: DatadogContracts8.V2.Ndm.Interfaces { get }
            var tags: DatadogContracts8.V2.Ndm.Tags { get }
        }
    }
}

extension DatadogContracts8.V2.Ndm: HTTP.Interface {}
