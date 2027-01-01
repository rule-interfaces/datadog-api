public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Kubernetes.Autoscaling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var recommendations: DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations { get }
        }
    }
}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters: HTTP.Interface {}
