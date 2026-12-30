public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Kubernetes.Autoscaling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var recommendations: DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations { get }
        }
    }
}

extension DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters: HTTP.Interface {}
