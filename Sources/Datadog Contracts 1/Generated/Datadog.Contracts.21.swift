public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.AiImpact {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserActivity: UserActivity.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts1.V2.AiImpact.UserActivity.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.AiImpact.UserActivity: HTTP.Interface {}

extension DatadogContracts1.V2.AiImpact.UserActivity.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ai_impact/user_activity"
        HTTP.Body.json(DatadogContracts1.V2.AiImpact.UserActivity.Request.Create.self)
    }
}

extension DatadogContracts1.V2.AiImpact.UserActivity {
    public enum Request {}
}

extension DatadogContracts1.V2.AiImpact.UserActivity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AIImpactUserActivityData]

        public init(data: [Datadog.AIImpactUserActivityData]) {
            self.data = data
        }
    }
}
