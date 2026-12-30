public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicDiscoveryClusteredPoints: TopicDiscoveryClusteredPoints.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsClusteredPointsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-clustered-points"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var topicId: String
        public var pageSize: Int64?
        public var pageToken: String?

        public init(topicId: String, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.topicId = topicId
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
