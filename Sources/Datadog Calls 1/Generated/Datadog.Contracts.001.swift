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

extension DatadogContracts.API.Unstable.Fleet.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tracers: Tracers.Interface, Sendable {
        public protocol Interface {
            func list(agentKey: String, _ query: DatadogContracts.API.Unstable.Fleet.Agents.Tracers.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FleetTracersResponse
        }
    }
}

extension DatadogContracts.API.Unstable.Fleet.Agents.Tracers: HTTP.Interface {}

extension DatadogContracts.API.Unstable.Fleet.Agents.Tracers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/unstable/fleet/agents"
        \.agentKey
        "tracers"
        HTTP.Query.form(DatadogContracts.API.Unstable.Fleet.Agents.Tracers.Request.ListQuery.self)
    }
}

extension DatadogContracts.API.Unstable.Fleet.Agents.Tracers {
    public enum Request {}
}

extension DatadogContracts.API.Unstable.Fleet.Agents.Tracers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageNumber: Int64?
        public var pageSize: Int64?
        public var sortAttribute: String?
        public var sortDescending: Bool?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, sortAttribute: String? = nil, sortDescending: Bool? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sortAttribute = sortAttribute
            self.sortDescending = sortDescending
        }
    }
}
