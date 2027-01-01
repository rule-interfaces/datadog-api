public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts1.V2.Agenthealth.Hosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func list(resourceId: String, _ query: DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AgentHealthHostIssuesResponse
        }
    }
}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues: HTTP.Interface {}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agenthealth/hosts"
        \.resourceId
        "issues"
        HTTP.Query.form(DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues {
    public enum Request {}
}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var agentType: DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery.AgentType?

        public init(agentType: DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery.AgentType? = nil) {
            self.agentType = agentType
        }
    }
}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery.AgentType {
    public var description: String { rawValue }
}

extension DatadogContracts1.V2.Agenthealth.Hosts.Issues.Request.ListQuery {
    public enum AgentType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case node
        case cluster
    }
}
