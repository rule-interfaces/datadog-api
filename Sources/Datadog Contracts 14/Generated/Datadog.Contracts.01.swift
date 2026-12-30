public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Login.OrgConfigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaxSessionDuration: MaxSessionDuration.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Request.Replace) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration: HTTP.Interface {}

extension DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/login/org_configs/max_session_duration"
        HTTP.Body.json(DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration {
    public enum Request {}
}

extension DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaxSessionDurationUpdateData

        public init(data: Datadog.MaxSessionDurationUpdateData) {
            self.data = data
        }
    }
}
