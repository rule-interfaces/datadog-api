public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts24.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var hosts: DatadogContracts24.V1.Tags.Hosts { get }
        }
    }
}

extension DatadogContracts24.V1.Tags: HTTP.Interface {}
