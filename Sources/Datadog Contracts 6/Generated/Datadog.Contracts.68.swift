import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Periodic: Periodic.Interface, Sendable {
        public protocol Interface {
            func list(
                clusterName: String,
                _ query: DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.ClusterAutoscalingRecommendationsResponse
        }
    }
}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic: HTTP.Interface {}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/kubernetes/autoscaling/clusters"
        \.clusterName
        "recommendations/periodic"
        HTTP.Query.form(DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic {
    public enum Request {}
}

extension DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[cluster_id]")
        public var filterClusterId: String?

        public init(filterClusterId: String? = nil) {
            self.filterClusterId = filterClusterId
        }
    }
}
