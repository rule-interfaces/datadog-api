import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts2.V2.Cost.Recommendations.Aggregate { get }
            func create(
                _ query: DatadogContracts2.V2.Cost.Recommendations.Request.CreateQuery,
                _ request: DatadogContracts2.V2.Cost.Recommendations.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.CostRecommendationArray
        }
    }
}

extension DatadogContracts2.V2.Cost.Recommendations: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Recommendations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/recommendations"
        HTTP.Query.form(DatadogContracts2.V2.Cost.Recommendations.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts2.V2.Cost.Recommendations.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Cost.Recommendations {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Recommendations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int32?
        @Named("page[token]")
        public var pageToken: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension DatadogContracts2.V2.Cost.Recommendations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RecommendationsFilterRequestData

        public init(data: Datadog.RecommendationsFilterRequestData) {
            self.data = data
        }
    }
}
