public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2.Ndm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var devices: DatadogContracts15.V2.Ndm.Tags.Devices { get }
            var interfaces: DatadogContracts15.V2.Ndm.Tags.Interfaces { get }
        }
    }
}

extension DatadogContracts15.V2.Ndm.Tags: HTTP.Interface {}
