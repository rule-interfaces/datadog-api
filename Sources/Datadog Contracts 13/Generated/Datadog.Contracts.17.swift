public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kubernetes: Kubernetes.Interface, Sendable {
        public protocol Interface {
            var autoscaling: DatadogContracts13.V2.Kubernetes.Autoscaling { get }
        }
    }
}

extension DatadogContracts13.V2.Kubernetes: HTTP.Interface {}
