public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            var periodic: DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic { get }
        }
    }
}

extension DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations: HTTP.Interface {}
