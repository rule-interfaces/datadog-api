public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            var periodic: DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic { get }
        }
    }
}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations: HTTP.Interface {}
