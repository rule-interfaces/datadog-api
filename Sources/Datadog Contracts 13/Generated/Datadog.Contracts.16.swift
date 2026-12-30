public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Kubernetes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autoscaling: Autoscaling.Interface, Sendable {
        public protocol Interface {
            var clusters: DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters { get }
        }
    }
}

extension DatadogContracts13.V2.Kubernetes.Autoscaling: HTTP.Interface {}
