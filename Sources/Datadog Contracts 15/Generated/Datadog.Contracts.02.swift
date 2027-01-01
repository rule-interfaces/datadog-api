public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var hosts: DatadogContracts15.V1.Tags.Hosts { get }
        }
    }
}

extension DatadogContracts15.V1.Tags: HTTP.Interface {}
