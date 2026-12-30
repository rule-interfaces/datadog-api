public import Datadog_Types
public import Datadog_Types_16
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Csm.Onboarding.Serverless {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CsmAgentsResponse
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents: HTTP.Interface {}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/onboarding/serverless/agents"
        HTTP.Query.form(DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents {
    public enum Request {}
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var size: Int32?
        public var query: String?
        public var orderDirection: DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery.OrderDirection?

        public init(page: Int32? = nil, size: Int32? = nil, query: String? = nil, orderDirection: DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery.OrderDirection? = nil) {
            self.page = page
            self.size = size
            self.query = query
            self.orderDirection = orderDirection
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery.OrderDirection {
    public var description: String { rawValue }
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.Request.ListQuery {
    public enum OrderDirection: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
